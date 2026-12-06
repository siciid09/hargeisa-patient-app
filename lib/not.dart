import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';

/// Notifications. Version 1 has none yet (PATIENT-APP-PLAN.md step 6); the
/// earlier screen showed invented messages and doctors, so it was removed.
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('inbox.title'))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.notifications_none_rounded, size: 56, color: Color(0xFF009E49)),
              const SizedBox(height: 16),
              Text(
                l10n.t('inbox.noNotifications'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.t('inbox.notificationsLater'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF687780)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
