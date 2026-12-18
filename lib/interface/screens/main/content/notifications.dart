import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({
    super.key,
    required this.notifications,
    required this.onDismissNotification,
  });

  final List<NotificationModel> notifications;
  final Future<void> Function(NotificationModel alert) onDismissNotification;

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(color: Color(0xFFEAF1FF), shape: BoxShape.circle),
              child: const Icon(Icons.notifications_none_rounded, color: Color(0xFF4778E7), size: 30),
            ),
            const SizedBox(height: 14),
            const Text(
          'No notifications available',
          style: TextStyle(
            color: Color(0xFF657795),
            fontWeight: FontWeight.w600,
          ),
            ),
            const SizedBox(height: 6),
            const Text('Items will appear here when available', style: TextStyle(color: Color(0xFF94A2B9), fontSize: 12)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
      itemCount: notifications.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final alert = notifications[index];
        final dismissKey =
            (alert.alertId ?? "${alert.alertType ?? 'notification'}_$index");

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
          onDismissed: (_) => onDismissNotification(alert),
          child: _NotificationTile(alert: alert),
        );
      },
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.alert});

  final NotificationModel alert;

  Color _severityColor(String severity) {
    switch (severity.toUpperCase()) {
      case 'HIGH':
      case 'CRITICAL':
        return const Color(0xFFE81D1D);
      case 'MEDIUM':
      case 'WARNING':
        return const Color(0xFFFF9E1A);
      default:
        return const Color(0xFF0B8BE0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String severity = alert.severityLevel ?? 'LOW';
    final Color severityColor = _severityColor(severity);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8EEF8)),
        boxShadow: const [BoxShadow(color: Color(0x0C1C438A), blurRadius: 14, offset: Offset(0, 5))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 11,
            height: 11,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: severityColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: severityColor.withValues(alpha: 0.45),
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
                        alert.alertType ?? 'Notification',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: Color(0xFF182B4D),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      alert.alertDate ?? '',
                      style: const TextStyle(
                        color: Color(0xFF92A0B8),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  alert.alertDescription ?? '',
                  style: const TextStyle(
                    height: 1.35,
                    color: Color(0xFF61718C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Affiliate ${alert.affiliateCode ?? '-'}  •  $severity',
                  style: const TextStyle(
                    color: Color(0xFF426ED1),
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
