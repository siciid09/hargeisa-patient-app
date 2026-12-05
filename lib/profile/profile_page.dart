import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';

import 'app_services.dart';
import 'change_password_page.dart';
import 'edit_profile_page.dart';
import 'profile_controller.dart';
import 'profile_models.dart';
import 'profile_service.dart';

class ProfilePage extends StatefulWidget {
  final ApiClient? apiClient;
  final AuthService? authService;

  const ProfilePage({
    super.key,
    this.apiClient,
    this.authService,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const primaryGreen = Color(0xFF009E49);
  static const darkGreen = Color(0xFF007A38);
  static const lightGreen = Color(0xFFEAF7EF);
  static const emergencyRed = Color(0xFFD71920);
  static const darkText = Color(0xFF17212A);
  static const secondaryText = Color(0xFF66747D);
  static const background = Color(0xFFF7FAF8);

  late final ProfileController _controller;

  @override
  void initState() {
    super.initState();

    final authService = widget.authService ?? AppServices.authService;
    final apiClient = widget.apiClient ?? AppServices.apiClient;

    _controller = ProfileController(
      profileService: ProfileService(apiClient: apiClient),
      authService: authService,
    )..addListener(_onChanged);

    _controller.load();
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

  @override
  Widget build(BuildContext context) {
    final profile = _controller.profile;

    if (_controller.isLoading && profile == null) {
      return const Scaffold(
        backgroundColor: background,
        body: Center(
          child: CircularProgressIndicator(color: primaryGreen),
        ),
      );
    }

    if (!_controller.isAuthenticated) {
      return _buildSignedOut();
    }

    if (profile == null) {
      return Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: RefreshIndicator(
            color: primaryGreen,
            onRefresh: _controller.load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 160),
                const Icon(
                  Icons.person_off_outlined,
                  size: 56,
                  color: secondaryText,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Unable to load your profile',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: darkText,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _controller.errorMessage ?? 'Please try again.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _controller.load,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Retry',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: background,
      body: RefreshIndicator(
        color: primaryGreen,
        onRefresh: _controller.load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 35),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileHeader(profile),
                    const SizedBox(height: 24),
                    _buildSectionTitle('My Information'),
                    const SizedBox(height: 10),
                    _buildInformationCard(profile),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Account'),
                    const SizedBox(height: 10),
                    _buildAccountCard(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Support'),
                    const SizedBox(height: 10),
                    _buildSupportCard(),
                    const SizedBox(height: 24),
                    _buildLogoutButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignedOut() {
    return Scaffold(
      backgroundColor: background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  color: lightGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  color: darkGreen,
                  size: 38,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Sign in to view your profile',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: darkText,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your hospital account and patient information will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: secondaryText,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context, rootNavigator: true)
                        .pushNamed('/auth');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Sign In',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      titleSpacing: 18,
      title: const Text(
        'Profile',
        style: TextStyle(
          color: darkText,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      ),
      actions: [
        IconButton(
          tooltip: 'Refresh profile',
          onPressed: _controller.isLoading ? null : _controller.load,
          icon: const Icon(Icons.refresh_rounded, color: darkGreen),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildProfileHeader(ProfileData profile) {
    final patient = profile.patient;
    final patientNumber = patient?.medicalRecordNumber;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [darkGreen, primaryGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withValues(alpha: 0.20),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 41,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 37,
                  backgroundColor: lightGreen,
                  child: Text(
                    profile.initials,
                    style: const TextStyle(
                      color: darkGreen,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome back',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      profile.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.badge_outlined,
                          color: Colors.white70,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            patientNumber == null || patientNumber.isEmpty
                                ? 'Patient record not linked'
                                : 'Patient No. $patientNumber',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _profileStat(
                  value: '${profile.stats.visitsCount}',
                  label: 'Visits',
                ),
              ),
              _verticalDivider(),
              Expanded(
                child: _profileStat(
                  value: '${profile.stats.appointmentsCount}',
                  label: 'Appointments',
                ),
              ),
              _verticalDivider(),
              Expanded(
                child: _profileStat(
                  value: patient == null ? '—' : '1',
                  label: 'Patient Record',
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: _editProfile,
              icon: const Icon(Icons.edit_rounded, size: 17),
              label: const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: Colors.white,
                foregroundColor: darkGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileStat({
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 8.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withValues(alpha: 0.20),
    );
  }

  Widget _buildInformationCard(ProfileData profile) {
    final patient = profile.patient;

    return _groupCard(
      children: [
        _profileValueTile(
          icon: Icons.person_outline_rounded,
          iconBackground: const Color(0xFFE9F7EF),
          iconColor: primaryGreen,
          title: 'Personal details',
          value: _personalDetailsValue(patient),
        ),
        _divider(),
        _profileValueTile(
          icon: Icons.phone_outlined,
          iconBackground: const Color(0xFFEFF6FF),
          iconColor: const Color(0xFF3670D8),
          title: 'Contact information',
          value: _contactValue(profile.account),
        ),
        _divider(),
        _profileValueTile(
          icon: Icons.location_on_outlined,
          iconBackground: const Color(0xFFF3F1FF),
          iconColor: const Color(0xFF7658D9),
          title: 'Address',
          value: profile.account.address ?? patient?.address ?? 'Not provided',
        ),
        _divider(),
        _profileValueTile(
          icon: Icons.contact_emergency_outlined,
          iconBackground: const Color(0xFFFFF1F1),
          iconColor: emergencyRed,
          title: 'Emergency contact',
          value: _emergencyValue(profile),
        ),
      ],
    );
  }

  String _personalDetailsValue(ProfilePatient? patient) {
    if (patient == null) return 'Patient record not linked';

    final parts = <String>[];
    if (patient.dateOfBirth != null && patient.dateOfBirth!.isNotEmpty) {
      parts.add(patient.dateOfBirth!);
    }
    if (patient.sexAtBirth != null && patient.sexAtBirth!.isNotEmpty) {
      parts.add(patient.sexAtBirth!);
    }
    if (parts.isEmpty) return patient.fullName;
    return '${patient.fullName} • ${parts.join(' • ')}';
  }

  String _contactValue(ProfileAccount account) {
    final items = <String>[];
    if (account.phone?.isNotEmpty == true) items.add(account.phone!);
    if (account.email?.isNotEmpty == true) items.add(account.email!);
    return items.isEmpty ? 'Not provided' : items.join(' • ');
  }

  String _emergencyValue(ProfileData profile) {
    final name = profile.account.emergencyContactName ??
        profile.patient?.emergencyContactName;
    final phone = profile.account.emergencyContactPhone ??
        profile.patient?.emergencyContactPhone;

    if (name == null && phone == null) return 'Not provided';
    if (name != null && phone != null) return '$name • $phone';
    return name ?? phone ?? 'Not provided';
  }

  Widget _buildAccountCard() {
    return _groupCard(
      children: [
        _profileActionTile(
          icon: Icons.password_rounded,
          iconBackground: const Color(0xFFEAF7EF),
          iconColor: darkGreen,
          title: 'Change password',
          subtitle: 'Update your account password securely',
          onTap: _changePassword,
        ),
      ],
    );
  }

  Widget _buildSupportCard() {
    return _groupCard(
      children: [
        _profileActionTile(
          icon: Icons.info_outline_rounded,
          iconBackground: const Color(0xFFEFF5FF),
          iconColor: const Color(0xFF3E6FD6),
          title: 'Account information',
          subtitle: _controller.profile!.account.status,
          onTap: _showAccountInformation,
        ),
      ],
    );
  }

  Widget _groupCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black.withValues(alpha: 0.035)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _profileValueTile({
    required IconData icon,
    required Color iconBackground,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconContainer(
            icon: icon,
            background: iconBackground,
            color: iconColor,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 10,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileActionTile({
    required IconData icon,
    required Color iconBackground,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Row(
            children: [
              _iconContainer(
                icon: icon,
                background: iconBackground,
                color: iconColor,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: darkText,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: secondaryText,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF99A3A8),
                size: 21,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconContainer({
    required IconData icon,
    required Color background,
    required Color color,
  }) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.only(left: 59),
      child: Divider(
        height: 1,
        thickness: 0.7,
        color: Colors.black.withValues(alpha: 0.045),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _showLogoutConfirmation,
        borderRadius: BorderRadius.circular(19),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF2F2),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: emergencyRed.withValues(alpha: 0.08),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: emergencyRed, size: 19),
              SizedBox(width: 8),
              Text(
                'Logout',
                style: TextStyle(
                  color: emergencyRed,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: darkText,
        fontSize: 17,
        fontWeight: FontWeight.w900,
      ),
    );
  }

  Future<void> _editProfile() async {
    final profile = _controller.profile;
    if (profile == null) return;

    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          profile: profile,
          controller: _controller,
        ),
      ),
    );

    if (mounted) _controller.load();
  }

  Future<void> _changePassword() async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ChangePasswordPage(controller: _controller),
      ),
    );

    if (changed == true && mounted) {
      _showMessage('Password changed successfully.');
    }
  }

  void _showAccountInformation() {
    final account = _controller.profile?.account;
    if (account == null) return;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Account information',
                style: TextStyle(
                  color: darkText,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              _sheetValue('Account ID', account.id),
              _sheetValue('Status', account.status),
              _sheetValue('Username', account.username ?? 'Not provided'),
              _sheetValue(
                'Member since',
                account.createdAt?.toLocal().toString().split(' ').first ??
                    'Not available',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetValue(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                color: secondaryText,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: darkText,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFEEEE),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    color: emergencyRed,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Logout from your account?',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Your current session will be cleared from this device.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(sheetContext),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: darkText,
                          side: BorderSide(color: Colors.grey.shade300),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _controller.isLoading
                            ? null
                            : () async {
                                Navigator.pop(sheetContext);
                                await _performLogout();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: emergencyRed,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _performLogout() async {
    try {
      await _controller.logout();

      if (!mounted) return;

      Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil(
        '/auth',
        (route) => false,
      );
    } on Exception catch (error) {
      if (mounted) {
        _showMessage('Logout failed: $error');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }
}
