import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class AnalysisPage extends StatelessWidget {
  const AnalysisPage({
    super.key,
    required this.alerts,
    required this.onDismissAlert,
  });

  final List<AnalyzeModel> alerts;
  final Future<void> Function(AnalyzeModel alert) onDismissAlert;

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) {
      return const Center(
        child: Text(
          'No analysis alerts available',
          style: TextStyle(
            color: Color(0xFF8B6B6B),
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      itemCount: alerts.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 0.8, color: Color(0xFFF1DCDC)),
      itemBuilder: (context, index) {
        final alert = alerts[index];
        final dismissKey = "${alert.title ?? "analysis"}_$index";

        return Dismissible(
          key: ValueKey<String>(dismissKey),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: const Color(0xFFD72D2D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.visibility_off_rounded,
              color: Colors.white,
            ),
          ),
          onDismissed: (_) => onDismissAlert(alert),
          child: _AlertTile(alert: alert),
        );
      },
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});

  final AnalyzeModel alert;

  @override
  Widget build(BuildContext context) {
    final String severity = (alert.severity ?? "").toUpperCase();
    final Color dotColor = severity == "HIGH"
        ? Colors.red
        : severity == "MEDIUM"
            ? Colors.orange
            : Colors.blue;
    final Color shadowColor = severity == "HIGH"
        ? Colors.redAccent.withValues(alpha: 0.45)
        : severity == "MEDIUM"
            ? Colors.orangeAccent.withValues(alpha: 0.45)
            : Colors.blueAccent.withValues(alpha: 0.45);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 11,
            height: 11,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        alert.title ?? "",
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: Color(0xFF2A1717),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "--",
                      style: TextStyle(
                        color: Color(0xFFAA7F7F),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  alert.alert ?? "",
                  style: const TextStyle(
                    height: 1.35,
                    color: Color(0xFF614141),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${alert.affiliateCode?.toUpperCase()}  •  ${alert.severity ?? "--"}',
                  style: const TextStyle(
                    color: Color(0xFFC24545),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
