import 'package:flutter/material.dart';

import 'settings_models.dart';

class SettingsUi {
  static const primaryGreen = Color(0xFF009E49);
  static const darkGreen = Color(0xFF007A38);
  static const lightGreen = Color(0xFFEAF7EF);
  static const darkText = Color(0xFF17212A);
  static const secondaryText = Color(0xFF66747D);
  static const background = Color(0xFFF7FAF8);
  static const border = Color(0xFFE8EEEA);
  static const danger = Color(0xFFD71920);
}

class SettingsAppBar extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onRefresh;
  final bool refreshing;

  const SettingsAppBar({
    super.key,
    this.onBack,
    this.onRefresh,
    this.refreshing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
        8,
        MediaQuery.paddingOf(context).top + 8,
        10,
        12,
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 19),
            color: SettingsUi.darkText,
          ),
          const Expanded(
            child: Text(
              'Settings & Support',
              style: TextStyle(
                color: SettingsUi.darkText,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: refreshing ? null : onRefresh,
            icon: refreshing
                ? const SizedBox(
                    width: 19,
                    height: 19,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded),
            color: SettingsUi.darkGreen,
          ),
        ],
      ),
    );
  }
}

class SettingsProfileHeader extends StatelessWidget {
  final SettingsUserSnapshot user;

  const SettingsProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final secondary = user.email ?? user.phone ?? 'Signed in patient';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SettingsUi.darkGreen, SettingsUi.primaryGreen],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            blurRadius: 24,
            offset: const Offset(0, 10),
            color: SettingsUi.darkGreen.withValues(alpha: .13),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 29,
            backgroundColor: Colors.white.withValues(alpha: .18),
            child: Text(
              user.initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.safeDisplayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  secondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .82),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (user.patientNumber != null) ...[
                  const SizedBox(height: 7),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Patient No. ${user.patientNumber}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.verified_user_outlined, color: Colors.white70),
        ],
      ),
    );
  }
}

class SettingsSection extends StatelessWidget {
  final SettingsSectionModel section;
  final ValueChanged<SettingsItemModel> onItemTap;

  const SettingsSection({
    super.key,
    required this.section,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 9),
          child: Text(
            section.title,
            style: const TextStyle(
              color: SettingsUi.secondaryText,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.1,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SettingsUi.border),
          ),
          child: Column(
            children: [
              for (var i = 0; i < section.items.length; i++) ...[
                SettingsItemTile(
                  item: section.items[i],
                  onTap: () => onItemTap(section.items[i]),
                ),
                if (i < section.items.length - 1)
                  const Divider(height: 1, indent: 68, endIndent: 16),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class SettingsItemTile extends StatelessWidget {
  final SettingsItemModel item;
  final VoidCallback? onTap;

  const SettingsItemTile({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = item.destructive ? SettingsUi.danger : SettingsUi.darkText;
    return Semantics(
      button: true,
      enabled: item.enabled,
      label: '${item.title}. ${item.subtitle}',
      child: ListTile(
        enabled: item.enabled,
        onTap: item.enabled ? onTap : null,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: item.destructive
                ? SettingsUi.danger.withValues(alpha: .08)
                : SettingsUi.lightGreen,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: item.destructive ? SettingsUi.danger : SettingsUi.darkGreen),
        ),
        title: Text(
          item.title,
          style: TextStyle(color: color, fontSize: 13.5, fontWeight: FontWeight.w800),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            item.subtitle,
            style: const TextStyle(color: SettingsUi.secondaryText, fontSize: 11, height: 1.25),
          ),
        ),
        trailing: item.value != null
            ? Text(
                item.value!,
                style: const TextStyle(color: SettingsUi.secondaryText, fontSize: 11, fontWeight: FontWeight.w700),
              )
            : const Icon(Icons.chevron_right_rounded, color: SettingsUi.secondaryText),
      ),
    );
  }
}

class SettingsErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onDismiss;
  final VoidCallback? onRetry;

  const SettingsErrorBanner({
    super.key,
    required this.message,
    this.onDismiss,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: SettingsUi.danger.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SettingsUi.danger.withValues(alpha: .15)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline_rounded, color: SettingsUi.danger, size: 21),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: SettingsUi.darkText, fontSize: 11.5, height: 1.35, fontWeight: FontWeight.w600),
            ),
          ),
          if (onRetry != null)
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          if (onDismiss != null)
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: onDismiss,
              icon: const Icon(Icons.close, size: 18),
            ),
        ],
      ),
    );
  }
}

class SettingsSignedOutView extends StatelessWidget {
  final VoidCallback? onSignIn;

  const SettingsSignedOutView({super.key, this.onSignIn});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: const BoxDecoration(color: SettingsUi.lightGreen, shape: BoxShape.circle),
              child: const Icon(Icons.lock_person_outlined, size: 36, color: SettingsUi.darkGreen),
            ),
            const SizedBox(height: 18),
            const Text(
              'Sign in to manage your account',
              textAlign: TextAlign.center,
              style: TextStyle(color: SettingsUi.darkText, fontSize: 19, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your account settings and patient support tools are available after you sign in.',
              textAlign: TextAlign.center,
              style: TextStyle(color: SettingsUi.secondaryText, fontSize: 12, height: 1.45),
            ),
            if (onSignIn != null) ...[
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSignIn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SettingsUi.primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text('Sign in', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SettingsSupportCard extends StatelessWidget {
  final SettingsSupportInfo info;

  const SettingsSupportCard({super.key, this.info = const SettingsSupportInfo.defaultValue()});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SettingsUi.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: SettingsUi.lightGreen, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.local_hospital_outlined, color: SettingsUi.darkGreen),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(info.title, style: const TextStyle(color: SettingsUi.darkText, fontSize: 13.5, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(info.description, style: const TextStyle(color: SettingsUi.secondaryText, fontSize: 11, height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsAboutCard extends StatelessWidget {
  final SettingsSupportInfo info;

  const SettingsAboutCard({super.key, this.info = const SettingsSupportInfo.defaultValue()});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SettingsUi.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(info.appName, style: const TextStyle(color: SettingsUi.darkText, fontSize: 13.5, fontWeight: FontWeight.w900)),
          const SizedBox(height: 5),
          Text(info.appVersionLabel, style: const TextStyle(color: SettingsUi.secondaryText, fontSize: 11)),
          const SizedBox(height: 12),
          const Text(
            'This patient portal is designed to help patients access their hospital information and manage supported account services.',
            style: TextStyle(color: SettingsUi.secondaryText, fontSize: 11, height: 1.45),
          ),
        ],
      ),
    );
  }
}

class SettingsSignOutButton extends StatelessWidget {
  final bool loading;
  final VoidCallback? onPressed;

  const SettingsSignOutButton({super.key, required this.loading, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: loading ? null : onPressed,
        icon: loading
            ? const SizedBox(width: 17, height: 17, child: CircularProgressIndicator(strokeWidth: 2, color: SettingsUi.danger))
            : const Icon(Icons.logout_rounded),
        label: Text(loading ? 'Signing out...' : 'Sign out'),
        style: OutlinedButton.styleFrom(
          foregroundColor: SettingsUi.danger,
          side: BorderSide(color: SettingsUi.danger.withValues(alpha: .22)),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}
