import 'package:flutter/material.dart';

import '../auth/auth_page.dart';
import '../profile/app_services.dart';
import '../profile/profile_page.dart';
import 'settings_controller.dart';
import 'settings_models.dart';
import 'settings_widgets.dart';

/// Production Settings & Support screen.
///
/// This screen intentionally does not create fake preference persistence.
/// Features that already exist in the application are opened from here,
/// while unsupported settings are not presented as if they were saved.
class SettingsPage extends StatefulWidget {
  final VoidCallback? onBack;
  final VoidCallback? onProfile;
  final VoidCallback? onSecurity;
  final VoidCallback? onSupport;

  const SettingsPage({
    super.key,
    this.onBack,
    this.onProfile,
    this.onSecurity,
    this.onSupport,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final SettingsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SettingsController(authService: AppServices.authService)
      ..addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _handleItem(SettingsItemModel item) async {
    switch (item.id) {
      case 'profile':
        if (widget.onProfile != null) {
          widget.onProfile!();
        } else {
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          );
        }
        break;
      case 'security':
        if (widget.onSecurity != null) {
          widget.onSecurity!();
        } else {
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          );
        }
        break;
      case 'support':
        widget.onSupport?.call();
        if (widget.onSupport == null) {
          await _showSupportDialog();
        }
        break;
      case 'about':
        await _showAboutDialog();
        break;
    }
  }

  Future<void> _showSupportDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Help & support'),
          content: const Text(
            'For patient account, appointment, or portal assistance, please contact the hospital reception or the support channel provided by your hospital.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showAboutDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('About this app'),
          content: const Text(
            'Hargeisa Group Hospital Patient Portal\n\nThis app provides supported patient-facing services such as appointments, health information, laboratory results, medications, profile access, and account support.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign out?'),
          content: const Text('You can sign in again at any time.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(backgroundColor: SettingsUi.danger),
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final success = await _controller.logout();
    if (!mounted) return;

    if (!success && _controller.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_controller.errorMessage!)),
      );
      return;
    }

    // AuthService broadcasts the unauthenticated state. We still return to
    // the existing auth screen explicitly so Settings never owns auth routing.
    await Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => AuthPage(
          authService: AppServices.authService,
          onAuthenticated: () => Navigator.of(context).pop(),
          onGuest: () => Navigator.of(context).pop(),
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SettingsUi.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            SettingsAppBar(
              onBack: widget.onBack,
              onRefresh: _controller.refresh,
              refreshing: _controller.isRefreshing,
            ),
            Expanded(
              child: _controller.isAuthenticated
                  ? RefreshIndicator(
                      color: SettingsUi.primaryGreen,
                      onRefresh: _controller.refresh,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                        padding: const EdgeInsets.fromLTRB(18, 14, 18, 36),
                        children: [
                          SettingsProfileHeader(user: _controller.user),
                          const SizedBox(height: 20),
                          if (_controller.hasError) ...[
                            SettingsErrorBanner(
                              message: _controller.errorMessage!,
                              onRetry: _controller.refresh,
                              onDismiss: _controller.clearError,
                            ),
                            const SizedBox(height: 16),
                          ],
                          for (final section in _controller.sections) ...[
                            SettingsSection(section: section, onItemTap: _handleItem),
                            const SizedBox(height: 20),
                          ],
                          const SettingsSupportCard(),
                          const SizedBox(height: 12),
                          const SettingsAboutCard(),
                          const SizedBox(height: 20),
                          SettingsSignOutButton(
                            loading: _controller.isSigningOut,
                            onPressed: _confirmLogout,
                          ),
                        ],
                      ),
                    )
                  : SettingsSignedOutView(
                      onSignIn: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AuthPage(
                              authService: AppServices.authService,
                              onAuthenticated: () => Navigator.of(context).pop(),
                              onGuest: () => Navigator.of(context).pop(),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
