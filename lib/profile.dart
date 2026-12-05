import 'package:flutter/material.dart';

class ProfilePage4 extends StatefulWidget {
  const ProfilePage4({super.key});

  @override
  State<ProfilePage4> createState() => _ProfilePage4State();
}

class _ProfilePage4State extends State<ProfilePage4> {
  static const Color primaryGreen = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color lightGreen = Color(0xFFEAF7EF);

  static const Color emergencyRed = Color(0xFFD71920);

  static const Color darkText = Color(0xFF17212A);
  static const Color secondaryText = Color(0xFF66747D);
  static const Color background = Color(0xFFF7FAF8);

  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                18,
                10,
                18,
                35,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileHeader(),
                  const SizedBox(height: 26),

                  _buildSectionTitle('My Information'),
                  const SizedBox(height: 10),
                  _buildInformationCard(),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Account'),
                  const SizedBox(height: 10),
                  _buildAccountCard(),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Privacy'),
                  const SizedBox(height: 10),
                  _buildPrivacyCard(),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Help'),
                  const SizedBox(height: 10),
                  _buildHelpCard(),

                  const SizedBox(height: 25),

                  _buildLogoutButton(),

                  const SizedBox(height: 24),

                  _buildAppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // APP BAR
  // ============================================================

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
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: _circleButton(
            icon: Icons.settings_outlined,
            onTap: _openSettings,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // PROFILE HEADER
  // ============================================================

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            darkGreen,
            primaryGreen,
          ],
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
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 82,
                    height: 82,
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://images.unsplash.com/photo-1531123897727-8f129e1688ce'
                        '?auto=format&fit=crop&w=500&q=90',
                        fit: BoxFit.cover,
                        errorBuilder: (
                          context,
                          error,
                          stackTrace,
                        ) {
                          return Container(
                            color: lightGreen,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.person_rounded,
                              size: 43,
                              color: primaryGreen,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      width: 27,
                      height: 27,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: primaryGreen,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        size: 13,
                        color: primaryGreen,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 15),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Mubarik Osman',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.badge_outlined,
                          color: Colors.white70,
                          size: 14,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Patient No. HGH-2026-00125',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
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
                  value: '12',
                  label: 'Visits',
                ),
              ),
              _verticalDivider(),
              Expanded(
                child: _profileStat(
                  value: '03',
                  label: 'Appointments',
                ),
              ),
              _verticalDivider(),
              Expanded(
                child: _profileStat(
                  value: '08',
                  label: 'Records',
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
              icon: const Icon(
                Icons.edit_rounded,
                size: 17,
              ),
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
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 9,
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

  // ============================================================
  // MY INFORMATION
  // ============================================================

  Widget _buildInformationCard() {
    return _groupCard(
      children: [
        _profileMenuTile(
          icon: Icons.person_outline_rounded,
          iconBackground: const Color(0xFFE9F7EF),
          iconColor: primaryGreen,
          title: 'Personal details',
          subtitle: 'Name, date of birth, gender',
          onTap: _openPersonalDetails,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.phone_outlined,
          iconBackground: const Color(0xFFEFF6FF),
          iconColor: const Color(0xFF3670D8),
          title: 'Contact information',
          subtitle: 'Phone number and email',
          onTap: _openContactInformation,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.location_on_outlined,
          iconBackground: const Color(0xFFF3F1FF),
          iconColor: const Color(0xFF7658D9),
          title: 'Address',
          subtitle: 'Residential address',
          onTap: _openAddress,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.contact_emergency_outlined,
          iconBackground: const Color(0xFFFFF1F1),
          iconColor: emergencyRed,
          title: 'Emergency contact',
          subtitle: 'Person to contact in an emergency',
          onTap: _openEmergencyContact,
        ),
      ],
    );
  }

  // ============================================================
  // ACCOUNT
  // ============================================================

  Widget _buildAccountCard() {
    return _groupCard(
      children: [
        _profileMenuTile(
          icon: Icons.lock_outline_rounded,
          iconBackground: const Color(0xFFEAF7EF),
          iconColor: darkGreen,
          title: 'Security',
          subtitle: 'Password and account security',
          onTap: _openSecurity,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.password_rounded,
          iconBackground: const Color(0xFFF0F5FF),
          iconColor: const Color(0xFF396DDB),
          title: 'Change password',
          subtitle: 'Update your account password',
          onTap: _changePassword,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.language_rounded,
          iconBackground: const Color(0xFFF3F1FF),
          iconColor: const Color(0xFF785BDD),
          title: 'Language',
          subtitle: 'English',
          onTap: _openLanguage,
        ),
        _divider(),
        _notificationTile(),
      ],
    );
  }

  Widget _notificationTile() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 4,
      ),
      child: Row(
        children: [
          _iconContainer(
            icon: Icons.notifications_none_rounded,
            background: const Color(0xFFFFF4E8),
            color: const Color(0xFFE77716),
          ),
          const SizedBox(width: 13),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Notification settings',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Appointment and health notifications',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: notificationsEnabled,
            activeTrackColor: primaryGreen,
            onChanged: (value) {
              setState(() {
                notificationsEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRIVACY
  // ============================================================

  Widget _buildPrivacyCard() {
    return _groupCard(
      children: [
        _profileMenuTile(
          icon: Icons.privacy_tip_outlined,
          iconBackground: const Color(0xFFEAF7EF),
          iconColor: primaryGreen,
          title: 'Privacy settings',
          subtitle: 'Manage your privacy preferences',
          onTap: _openPrivacySettings,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.data_usage_outlined,
          iconBackground: const Color(0xFFF0F5FF),
          iconColor: const Color(0xFF406DD8),
          title: 'Data permissions',
          subtitle: 'Control how your health data is used',
          onTap: _openDataPermissions,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.verified_user_outlined,
          iconBackground: const Color(0xFFF3F1FF),
          iconColor: const Color(0xFF785BDD),
          title: 'Consent',
          subtitle: 'Review your healthcare consent',
          onTap: _openConsent,
        ),
      ],
    );
  }

  // ============================================================
  // HELP
  // ============================================================

  Widget _buildHelpCard() {
    return _groupCard(
      children: [
        _profileMenuTile(
          icon: Icons.help_outline_rounded,
          iconBackground: const Color(0xFFEAF7EF),
          iconColor: primaryGreen,
          title: 'Help Center',
          subtitle: 'Guides and support',
          onTap: _openHelpCenter,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.support_agent_rounded,
          iconBackground: const Color(0xFFEFF5FF),
          iconColor: const Color(0xFF3E6FD6),
          title: 'Contact Hospital',
          subtitle: 'Call or contact Hargeisa Group Hospital',
          onTap: _contactHospital,
        ),
        _divider(),
        _profileMenuTile(
          icon: Icons.quiz_outlined,
          iconBackground: const Color(0xFFFFF4E9),
          iconColor: const Color(0xFFE67816),
          title: 'FAQ',
          subtitle: 'Frequently asked questions',
          onTap: _openFaq,
        ),
      ],
    );
  }

  // ============================================================
  // GENERIC GROUP CARD
  // ============================================================

  Widget _groupCard({
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.035),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  // ============================================================
  // MENU TILE
  // ============================================================

  Widget _profileMenuTile({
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
          padding: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 10,
          ),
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
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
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
      child: Icon(
        icon,
        color: color,
        size: 22,
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.only(
        left: 59,
      ),
      child: Divider(
        height: 1,
        thickness: 0.7,
        color: Colors.black.withValues(alpha: 0.045),
      ),
    );
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  Widget _buildLogoutButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _logout,
        borderRadius: BorderRadius.circular(19),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 15,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF2F2),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: emergencyRed.withValues(
                alpha: 0.08,
              ),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout_rounded,
                color: emergencyRed,
                size: 19,
              ),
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

  // ============================================================
  // FOOTER
  // ============================================================

  Widget _buildAppFooter() {
    return Center(
      child: Column(
        children: [
          Image.asset(
            'asset/logo/image.png',
            width: 62,
            height: 62,
            fit: BoxFit.contain,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return const Icon(
                Icons.local_hospital_rounded,
                color: primaryGreen,
                size: 42,
              );
            },
          ),
          const SizedBox(height: 7),
          const Text(
            'HARGEISA GROUP HOSPITAL',
            style: TextStyle(
              color: darkText,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Caring for a Healthier Somaliland',
            style: TextStyle(
              color: secondaryText,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Version 1.0.0',
            style: TextStyle(
              color: Color(0xFF9AA3A8),
              fontSize: 8.5,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ACTIONS
  // ============================================================

  void _editProfile() {
    _showMessage('Edit Profile');
  }

  void _openPersonalDetails() {
    _showMessage('Personal details');
  }

  void _openContactInformation() {
    _showMessage('Contact information');
  }

  void _openAddress() {
    _showMessage('Address');
  }

  void _openEmergencyContact() {
    _showMessage('Emergency contact');
  }

  void _openSecurity() {
    _showMessage('Security');
  }

  void _changePassword() {
    _showMessage('Change password');
  }

  void _openLanguage() {
    _showLanguageSheet();
  }

  void _openPrivacySettings() {
    _showMessage('Privacy settings');
  }

  void _openDataPermissions() {
    _showMessage('Data permissions');
  }

  void _openConsent() {
    _showMessage('Consent');
  }

  void _openHelpCenter() {
    _showMessage('Help Center');
  }

  void _contactHospital() {
    _showMessage('Contact Hospital');
  }

  void _openFaq() {
    _showMessage('Frequently Asked Questions');
  }

  void _openSettings() {
    _showMessage('Settings');
  }

  void _logout() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            30,
          ),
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
                'You can sign in again anytime using your account.',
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
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: darkText,
                        side: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 13,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);

                        _showMessage(
                          'Logout successful',
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: emergencyRed,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 13,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // LANGUAGE
  // ============================================================

  void _showLanguageSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              18,
              2,
              18,
              25,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose Language',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Select your preferred language.',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 18),
                _languageOption(
                  'English',
                  'English',
                  true,
                ),
                const SizedBox(height: 8),
                _languageOption(
                  'Somali',
                  'Soomaali',
                  false,
                ),
                const SizedBox(height: 8),
                _languageOption(
                  'Arabic',
                  'العربية',
                  false,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _languageOption(
    String title,
    String subtitle,
    bool selected,
  ) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);

        _showMessage('$title selected');
      },
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? lightGreen
              : const Color(0xFFF8FAF9),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: selected
                ? primaryGreen.withValues(alpha: 0.18)
                : Colors.black.withValues(alpha: 0.035),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 41,
              height: 41,
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white
                    : Colors.white,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                title == 'English'
                    ? 'EN'
                    : title == 'Somali'
                        ? 'SO'
                        : 'AR',
                style: TextStyle(
                  color: selected
                      ? primaryGreen
                      : secondaryText,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: secondaryText,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                color: primaryGreen,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SMALL UTILITIES
  // ============================================================

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Ink(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: lightGreen,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            icon,
            color: darkGreen,
            size: 21,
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(
            milliseconds: 1200,
          ),
        ),
      );
  }
}