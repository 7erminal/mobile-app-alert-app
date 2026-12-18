import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardScreen extends StatefulWidget {
	const DashboardScreen({super.key});

	static const String id = '/dashboard';

	@override
	State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
	static const String _dismissedAnalysisAlertsKey =
			'dismissed_dashboard_analysis_alerts';
	static const String _dismissedNotificationsKey =
			'dismissed_dashboard_notifications';

	String selectedSeverityFilter = "ALL";
	List<AnalyzeModel> _visibleAlerts = <AnalyzeModel>[];
	Set<String> _dismissedAlertTitles = <String>{};
	Set<String> _dismissedNotificationIds = <String>{};
	int alertCount = 0;

	String selectedMode = "Notifications";
	bool _isLoading = false;

	final GlobalKey<RefreshIndicatorState> refreshKey =
	GlobalKey<RefreshIndicatorState>();

	@override
	void initState() {
		super.initState();
		_loadVisibleAlerts();
		WidgetsBinding.instance.addPostFrameCallback((_) {
			_fetchNotifications();
		});
	}

	Future<void> _fetchNotifications() async {
		if (!mounted) return;
		setState(() => _isLoading = true);
		await ApiFetcher.instance.getNotifications(phoneNumber: "", network: "");
		if (mounted) {
			setState(() => _isLoading = false);
		}
	}

	Future<void> _fetchAnalysis() async {
		if (!mounted) return;
		setState(() => _isLoading = true);
		await ApiFetcher.instance.getAnalysis(phoneNumber: "", network: "");
		if (mounted) {
			await _loadVisibleAlerts();
			setState(() => _isLoading = false);
		}
	}

	void _onModeSelected(String mode) {
		if (mode == selectedMode) return;
		setState(() => selectedMode = mode);

		if (mode == "Notifications") {
			_fetchNotifications();
		} else {
			_fetchAnalysis();
		}
	}

	Future<void> _dismissAnalysisAlert(AnalyzeModel alert) async {
		final String key = alert.title ?? "";
		if (key.isEmpty) return;

		final SharedPreferences prefs = await SharedPreferences.getInstance();
		final Set<String> updated = <String>{..._dismissedAlertTitles, key};
		await prefs.setStringList(_dismissedAnalysisAlertsKey, updated.toList());

		if (!mounted) return;
		setState(() {
			_dismissedAlertTitles = updated;
			_visibleAlerts.removeWhere((a) => (a.title ?? "") == key);
			alertCount = _visibleAlerts.length;
		});
	}

	Future<void> _dismissNotificationAlert(NotificationModel alert) async {
		final String key = alert.alertId ?? "";
		if (key.isEmpty) return;

		final SharedPreferences prefs = await SharedPreferences.getInstance();
		final Set<String> updated = <String>{..._dismissedNotificationIds, key};
		await prefs.setStringList(_dismissedNotificationsKey, updated.toList());

		if (!mounted) return;
		setState(() {
			_dismissedNotificationIds = updated;
		});
	}

	Future<void> _loadVisibleAlerts() async {
		final SharedPreferences prefs = await SharedPreferences.getInstance();

		final Set<String> dismissedAnalysis =
				prefs.getStringList(_dismissedAnalysisAlertsKey)?.toSet() ??
						<String>{};

		final Set<String> dismissedNotifications =
				prefs.getStringList(_dismissedNotificationsKey)?.toSet() ?? <String>{};

		if (!mounted) return;
		setState(() {
			_dismissedAlertTitles = dismissedAnalysis;
			_dismissedNotificationIds = dismissedNotifications;
			_visibleAlerts = _buildVisibleAlerts(selectedSeverityFilter);
		});
	}

	List<AnalyzeModel> _allAnalyzeAlerts() {
		final List<AnalyzeModel> alerts = <AnalyzeModel>[];

		for (final analysisModel in systemBloc.analysis) {
			final bool matchesAffiliate = systemBloc.selectedAffiliateCode == "ALL" ||
					analysisModel.affiliateCode == systemBloc.selectedAffiliateCode;
			if (!matchesAffiliate) {
				continue;
			}

			alerts.addAll(
				(analysisModel.analysis ?? <AnalyzeModel>[]).where(
							(alert) => !_dismissedAlertTitles.contains(alert.title ?? ""),
				),
			);
		}

		return alerts;
	}

	List<AnalyzeModel> _buildVisibleAlerts(String severity) {
		final List<AnalyzeModel> alerts = _allAnalyzeAlerts();
		alertCount = alerts.length;

		if (severity == "ALL") {
			return alerts;
		}

		return alerts.where((alert) => alert.severity == severity).toList();
	}

	List<NotificationModel> _allNotifications() {
		final String selected = systemBloc.selectedAffiliateCode;

		return systemBloc.notifications
				.where((n) => selected == "ALL" || n.affiliateCode?.toUpperCase() == selected.toUpperCase())
				.where((n) {
			final String id = n.alertId ?? "";
			return !_dismissedNotificationIds.contains(id);
		}).toList();
	}

	List<NotificationModel> _buildVisibleNotifications(String severity) {
		final List<NotificationModel> all = _allNotifications();
		if (severity == "ALL") {
			return all;
		}
		return all.where((n) => (n.severityLevel ?? "") == severity).toList();
	}

	void _onSeveritySelected(String severity) {
		setState(() {
			selectedSeverityFilter = severity;
			_visibleAlerts = _buildVisibleAlerts(severity);
		});
	}

	void _onAffiliateCodeSelected(String? affiliateCode) {
		if (affiliateCode == null) return;
		systemBloc.updateSelectedAffiliateCode(affiliateCode);

		setState(() {
			_visibleAlerts = _buildVisibleAlerts(selectedSeverityFilter);
		});
	}

	List<String> _affiliateCodeOptions() {
		final List<String> affiliateCodes =
		systemBloc.affiliateCodes.whereType<String>().toList();

		if (!affiliateCodes.contains("ALL")) {
			affiliateCodes.insert(0, "ALL");
		}

		return affiliateCodes;
	}

	Future<void> refreshDetails() async {
		if (!mounted) return;
		refreshKey.currentState?.show(atTop: false);
		FocusManager.instance.primaryFocus?.unfocus();

		if (selectedMode == "Notifications") {
			await _fetchNotifications();
		} else {
			await _fetchAnalysis();
		}
	}

	@override
	Widget build(BuildContext context) {
		systemBloc = Provider.of<SystemBloc>(context);
		final Size size = MediaQuery.of(context).size;
		final double topPanelHeight = (size.height * 0.35).clamp(260.0, 330.0);

		return RefreshIndicator(
			key: refreshKey,
			onRefresh: refreshDetails,
			child: Scaffold(
				backgroundColor: const Color(0xFFF4F7FD),
				body: SizedBox(
					width: size.width,
					height: size.height,
					child: Stack(
						children: [
							_buildTopPanel(context, topPanelHeight),
							Positioned(
								top: topPanelHeight - 24,
								left: 0,
								right: 0,
								bottom: 0,
								child: _buildAlertsPanel(context),
							),
						],
					),
				),
			),
		);
	}

	Widget _buildTopPanel(BuildContext context, double topPanelHeight) {
		final List<String> affiliateCodes = _affiliateCodeOptions();
		final String? selectedAffiliate =
		affiliateCodes.contains(systemBloc.selectedAffiliateCode)
				? systemBloc.selectedAffiliateCode
				: null;

		return Container(
			height: topPanelHeight,
			width: double.infinity,
			decoration: const BoxDecoration(
				gradient: LinearGradient(
					begin: Alignment.topLeft,
					end: Alignment.bottomRight,
					colors: [Color(0xFF123B9D), Color(0xFF2468E8), Color(0xFF16A8D5)],
				),
			),
			child: Stack(
				children: [
					Positioned(
						top: -90,
						right: -40,
						child: Container(
							width: 190,
							height: 190,
							decoration: BoxDecoration(
								color: BrandColors.white.withValues(alpha: 0.08),
								shape: BoxShape.circle,
							),
						),
					),
					SafeArea(
						bottom: false,
						child: Padding(
							padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
							child: Column(
								crossAxisAlignment: CrossAxisAlignment.start,
								children: [
									Row(
										children: [
											const Expanded(child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Text('SUPPORT OVERVIEW', style: TextStyle(color: Color(0xFFBBD9FF), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.3)),
													SizedBox(height: 4),
													Text('Dashboard', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
												],
											)),
											Container(
											height: 40,
											padding: const EdgeInsets.symmetric(horizontal: 12),
											decoration: BoxDecoration(
												borderRadius: BorderRadius.circular(24),
												border:
												Border.all(color: BrandColors.white.withValues(alpha: 0.4), width: 1.0),
											),
											child: DropdownButtonHideUnderline(
												child: DropdownButton<String>(
													value: selectedAffiliate,
													hint: const Text(
														"Affiliate",
														style: TextStyle(
															color: BrandColors.white,
															fontWeight: FontWeight.w600,
														),
													),
													iconEnabledColor: BrandColors.white,
													dropdownColor: BrandColors.secondaryColor,
													style: const TextStyle(
														color: BrandColors.white,
														fontWeight: FontWeight.w600,
													),
													onChanged: _onAffiliateCodeSelected,
													items: affiliateCodes
															.map((code) => DropdownMenuItem<String>(
														value: code,
														child: Text(code.toUpperCase()),
													))
															.toList(),
												),
											),
										),
										],
									),
									const SizedBox(height: 12),
									Row(
										children: [
											Expanded(
												child: _TopPanelPill(
													label: "Notifications",
													value: selectedMode,
													onTap: () => _onModeSelected("Notifications"),
												),
											),
											const SizedBox(width: 10),
											Expanded(
												child: _TopPanelPill(
													label: "Analysis",
													value: selectedMode,
													onTap: () => _onModeSelected("Analysis"),
												),
											),
										],
									),
									const SizedBox(height: 14),
									Row(
										children: [
											Expanded(
												child: _MetricBlock(
													value: systemBloc.failureRate,
													label: 'Failure Rate',
												),
											),
											const _MetricPipe(),
											Expanded(
												child: _MetricBlock(
													value: systemBloc.topFailedTransaction,
													label: 'Top failing',
													fontSize: 20,
												),
											),
											const _MetricPipe(),
											Expanded(
												child: _MetricBlock(
													value: "$alertCount",
													label: 'Issues',
												),
											),
										],
									),
								],
							),
						),
					),
				],
			),
		);
	}

	Widget _buildAlertsPanel(BuildContext context) {
		return Container(
			decoration: const BoxDecoration(
				color: Color(0xFFF7F9FE),
				borderRadius: BorderRadius.only(
					topLeft: Radius.circular(34),
					topRight: Radius.circular(34),
				),
			),
			child: ClipRRect(
				borderRadius: const BorderRadius.only(
					topLeft: Radius.circular(34),
					topRight: Radius.circular(34),
				),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						const SizedBox(height: 18),
						Padding(
							padding: const EdgeInsets.symmetric(horizontal: 22),
							child: Text(
								selectedMode == 'Notifications' ? 'Recent alerts' : 'Analysis alerts',
								style: Theme.of(context).textTheme.titleLarge?.copyWith(
									fontWeight: FontWeight.w800,
									color: const Color(0xFF14264B),
								),
							),
						),
						const Padding(padding: EdgeInsets.fromLTRB(22, 4, 22, 8), child: Text('Filter by severity', style: TextStyle(color: Color(0xFF7889A6), fontSize: 12, fontWeight: FontWeight.w500))),
						Row(
							children: [
								const Spacer(),
								Pill(
									title: "HIGH",
									onPressed: () => _onSeveritySelected("HIGH"),
									backgroundColor: selectedSeverityFilter == "HIGH"
											? BrandColors.secondaryColor
											: BrandColors.secondaryColorDark,
									isSelected: selectedSeverityFilter == "HIGH",
								),
								const SizedBox(width: 8),
								Pill(
									title: "MEDIUM",
									onPressed: () => _onSeveritySelected("MEDIUM"),
									backgroundColor: selectedSeverityFilter == "MEDIUM"
											? BrandColors.secondaryColor
											: BrandColors.secondaryColorDark,
									isSelected: selectedSeverityFilter == "MEDIUM",
								),
								const SizedBox(width: 8),
								Pill(
									title: "LOW",
									onPressed: () => _onSeveritySelected("LOW"),
									backgroundColor: selectedSeverityFilter == "LOW"
											? BrandColors.secondaryColor
											: BrandColors.secondaryColorDark,
									isSelected: selectedSeverityFilter == "LOW",
								),
								const SizedBox(width: 8),
								Pill(
									title: "ALL",
									onPressed: () => _onSeveritySelected("ALL"),
									backgroundColor: selectedSeverityFilter == "ALL"
											? BrandColors.secondaryColor
											: BrandColors.secondaryColorDark,
									isSelected: selectedSeverityFilter == "ALL",
								),
								const Spacer(),
							],
						),
						const SizedBox(height: 8),
						Expanded(
							child: _isLoading
									? const Center(
								child: CircularProgressIndicator(
									strokeWidth: 3,
									valueColor: AlwaysStoppedAnimation<Color>(
										BrandColors.primaryColor,
									),
								),
							)
									: selectedMode == "Notifications"
									? NotificationsPage(
								notifications:
								_buildVisibleNotifications(selectedSeverityFilter),
								onDismissNotification: _dismissNotificationAlert,
							)
									: AnalysisPage(
								alerts: _visibleAlerts,
								onDismissAlert: _dismissAnalysisAlert,
							),
						),
					],
				),
			),
		);
	}
}

class _MetricBlock extends StatelessWidget {
	const _MetricBlock({
		required this.value,
		required this.label,
		this.fontSize,
	});

	final String value;
	final String label;
	final double? fontSize;

	@override
	Widget build(BuildContext context) {
		return Column(
			mainAxisSize: MainAxisSize.min,
			children: [
				Text(
					value,
					maxLines: 1,
					overflow: TextOverflow.ellipsis,
					textAlign: TextAlign.center,
					style: TextStyle(
						color: BrandColors.white,
						fontWeight: FontWeight.w900,
						fontSize: fontSize ?? 28,
						height: 1,
					),
				),
				const SizedBox(height: 8),
				Text(
					label,
					textAlign: TextAlign.center,
					style: TextStyle(
						color: BrandColors.white.withValues(alpha: 0.9),
						fontSize: 13,
						fontWeight: FontWeight.w500,
					),
				),
			],
		);
	}
}

class _TopPanelPill extends StatelessWidget {
	const _TopPanelPill({
		required this.label,
		required this.value,
		this.onTap,
	});

	final String label;
	final String value;
	final VoidCallback? onTap;

	@override
	Widget build(BuildContext context) {
		final bool isSelected = value == label;

		return InkWell(
			onTap: onTap,
			borderRadius: BorderRadius.circular(22),
			child: Container(
				padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
				decoration: BoxDecoration(
					color:
					isSelected ? BrandColors.white : BrandColors.white.withValues(alpha: 0.15),
					borderRadius: BorderRadius.circular(22),
				),
				child: Center(
					child: Text(
						label,
						style: TextStyle(
							color: isSelected ? BrandColors.secondaryColor : BrandColors.white,
							fontWeight: FontWeight.w700,
							fontSize: 12,
						),
					),
				),
			),
		);
	}
}

class _MetricPipe extends StatelessWidget {
	const _MetricPipe();

	@override
	Widget build(BuildContext context) {
		return Text(
			'|',
			style: TextStyle(
				color: BrandColors.white.withValues(alpha: 0.8),
				fontWeight: FontWeight.w300,
				fontSize: 36,
			),
		);
	}
}

enum AlertSeverity { critical, warning, info }

extension AlertSeverityColors on AlertSeverity {
	Color get dotColor {
		switch (this) {
			case AlertSeverity.critical:
				return const Color(0xFFE81D1D);
			case AlertSeverity.warning:
				return const Color(0xFFFF9E1A);
			case AlertSeverity.info:
				return const Color(0xFF0B8BE0);
		}
	}
}