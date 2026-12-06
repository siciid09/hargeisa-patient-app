import 'package:flutter/material.dart';

import 'package:hargeisa_app/appointments/appointments_page.dart';
import 'package:hargeisa_app/auth/auth_page.dart';
import 'package:hargeisa_app/doctors/doctors_departments_page.dart';
import 'package:hargeisa_app/health/health_page.dart';
import 'package:hargeisa_app/home/home_page.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/medical/medications_page.dart';
import 'package:hargeisa_app/not.dart';
import 'package:hargeisa_app/profile/app_services.dart';
import 'package:hargeisa_app/profile/profile_page.dart';
import 'package:hargeisa_app/lab/laboratory_page.dart';
import 'package:hargeisa_app/patient/patient_screens.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({
    super.key,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  static const Color primaryGreen = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color background = Color(0xFFF7FAF8);
  static const Color darkText = Color(0xFF17212A);
  static const Color mutedText = Color(0xFF687780);

  static const int homeIndex = 0;
  static const int appointmentsIndex = 1;
  static const int healthIndex = 2;
  static const int notificationsIndex = 3;
  static const int profileIndex = 4;

  int _currentIndex = homeIndex;
  int _bookingRequestId = 0;

  final List<GlobalKey<NavigatorState>> _navigatorKeys =
      List.generate(5, (_) => GlobalKey<NavigatorState>());

  final GlobalKey<AppointmentsPageState> _appointmentsKey =
      GlobalKey<AppointmentsPageState>();

  List<Widget> _rootPages(BuildContext context) {
    return [
      HomePage(
        apiClient: AppServices.apiClient,
        authService: AppServices.authService,
        onOpenAppointments: ({String? action}) {
          if (action == 'book') {
            _openBookingFromHome();
          } else {
            _onTabSelected(appointmentsIndex);
          }
        },
        onOpenDoctors: ({String? action}) {
          _openDoctorsAndDepartments(openDepartments: false);
        },
        onOpenDepartments: ({String? action}) {
          _openDoctorsAndDepartments(openDepartments: true);
        },
        onOpenHealth: () {
          _onTabSelected(healthIndex);
        },
        onOpenLaboratory: () {
          _openLaboratory();
        },
        onOpenMedications: () {
          _openMedications();
        },
        onOpenBilling: () {
          Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => ReceiptsPage(apiClient: AppServices.apiClient),
          ));
        },
        onOpenNotifications: () {
          _onTabSelected(notificationsIndex);
        },
        onOpenProfile: () {
          _onTabSelected(profileIndex);
        },
        onLogin: () {
          _openAuth();
        },
        onRegister: () {
          _openAuth();
        },
      ),
      AppointmentsPage(
        key: _appointmentsKey,
        apiClient: AppServices.apiClient,
        authService: AppServices.authService,
        autoOpenBooking: false,
      ),
      HealthPage(
        apiClient: AppServices.apiClient,
        authService: AppServices.authService,
        onLogin: _openAuth,
        onRegister: _openAuth,
        onOpenMedications: _openMedications,
        onOpenLaboratory: _openLaboratory,
      ),
      const NotificationsPage(),
      ProfilePage(
        apiClient: AppServices.apiClient,
        authService: AppServices.authService,
      ),
    ];
  }

late final List<Widget> _rootPagesList;

@override
void initState() {
  super.initState();
  _rootPagesList = _rootPages(context);
}

@override
Widget build(BuildContext context) {
  return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          return;
        }

        _handleSystemBack();
      },
      child: Scaffold(
        backgroundColor: background,
        body: IndexedStack(
          index: _currentIndex,
        children: [
  for (int i = 0; i < _rootPagesList.length; i++)
    _TabNavigator(
      navigatorKey: _navigatorKeys[i],
      rootPage: _rootPagesList[i],
    ),
],
        ),
        bottomNavigationBar: _HospitalBottomNavigation(
          currentIndex: _currentIndex,
          onChanged: _onTabSelected,
        ),
      ),
    );
  }

  void _openAuth() {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(
      MaterialPageRoute(
        builder: (_) => AuthPage(
          authService: AppServices.authService,
          onAuthenticated: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pop();
          },
          onGuest: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pop();
          },
        ),
      ),
    );
  }

  void _openBookingFromHome() {
    _bookingRequestId++;
    _onTabSelected(appointmentsIndex);

    final requestId = _bookingRequestId;

    Future.delayed(
      const Duration(milliseconds: 180),
      () {
        if (!mounted || requestId != _bookingRequestId) {
          return;
        }

        _appointmentsKey.currentState?.openBookingSheet();
      },
    );
  }

  void _openDoctorsAndDepartments({
    bool openDepartments = false,
  }) {
    final navigator = _navigatorKeys[homeIndex].currentState;

    if (navigator == null) {
      return;
    }

    navigator.push(
      MaterialPageRoute(
        builder: (_) => DoctorsDepartmentsPage(
          apiClient: AppServices.apiClient,
          authService: AppServices.authService,
          onBookAppointment: ({
            String? doctorId,
            String? departmentId,
          }) {
            Navigator.of(context).pop();
            _openBookingFromHome();
          },
        ),
      ),
    );
  }

  void _openLaboratory() {
    final navigator = _navigatorKeys[healthIndex].currentState;

    if (navigator == null) {
      return;
    }

    navigator.push(
      MaterialPageRoute(
        builder: (_) => LaboratoryPage(
          onBack: () {
            navigator.maybePop();
          },
        ),
      ),
    );
  }

  void _openMedications() {
    final navigator = _navigatorKeys[healthIndex].currentState;

    if (navigator == null) {
      return;
    }

    navigator.push(
      MaterialPageRoute(
        builder: (_) => MedicationsPage(
          onBack: () {
            navigator.maybePop();
          },
        ),
      ),
    );
  }

  void openDoctorsAndDepartments() {
    _openDoctorsAndDepartments();
  }

  void openLaboratory() {
    _openLaboratory();
  }

  void openMedications() {
    _openMedications();
  }

  void openAppointments({
    bool booking = false,
  }) {
    if (booking) {
      _openBookingFromHome();
    } else {
      _onTabSelected(appointmentsIndex);
    }
  }

  void openHealth() {
    _onTabSelected(healthIndex);
  }

  void openNotifications() {
    _onTabSelected(notificationsIndex);
  }

  void openProfile() {
    _onTabSelected(profileIndex);
  }

  void _onTabSelected(int index) {
    if (index < 0 || index > 4) {
      return;
    }

    if (index == _currentIndex) {
      _popCurrentTabToRoot();
      return;
    }

    setState(() {
      _currentIndex = index;
    });
  }

  Future<void> _handleSystemBack() async {
    final currentNavigator =
        _navigatorKeys[_currentIndex].currentState;

    if (currentNavigator == null) {
      return;
    }

    if (currentNavigator.canPop()) {
      currentNavigator.pop();
      return;
    }

    if (_currentIndex != homeIndex) {
      setState(() {
        _currentIndex = homeIndex;
      });
    }
  }

  void _popCurrentTabToRoot() {
    final navigator =
        _navigatorKeys[_currentIndex].currentState;

    if (navigator == null) {
      return;
    }

    navigator.popUntil(
      (route) => route.isFirst,
    );
  }
}

class _TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget rootPage;

  const _TabNavigator({
    required this.navigatorKey,
    required this.rootPage,
  });

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => rootPage,
        );
      },
    );
  }
}

class _HospitalBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChanged;

  const _HospitalBottomNavigation({
    required this.currentIndex,
    required this.onChanged,
  });

  static const Color primaryGreen = Color(0xFF009E49);
  static const Color darkText = Color(0xFF17212A);
  static const Color mutedText = Color(0xFF687780);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final destinations = [
      _NavigationDestinationData(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        label: l10n.navigationHome,
      ),
      _NavigationDestinationData(
        icon: Icons.calendar_month_outlined,
        selectedIcon: Icons.calendar_month_rounded,
        label: l10n.navigationAppointments,
      ),
      _NavigationDestinationData(
        icon: Icons.favorite_outline_rounded,
        selectedIcon: Icons.favorite_rounded,
        label: l10n.navigationHealth,
      ),
      _NavigationDestinationData(
        icon: Icons.notifications_none_rounded,
        selectedIcon: Icons.notifications_rounded,
        label: l10n.navigationInbox,
        showBadge: true,
      ),
      _NavigationDestinationData(
        icon: Icons.person_outline_rounded,
        selectedIcon: Icons.person_rounded,
        label: l10n.navigationProfile,
      ),
    ];

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0x0A000000),
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 22,
              offset: Offset(0, -6),
            ),
          ],
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            height: 78,
            indicatorColor:
                primaryGreen.withValues(alpha: 0.10),
            labelTextStyle:
                WidgetStateProperty.resolveWith(
              (states) {
                final selected =
                    states.contains(
                  WidgetState.selected,
                );

                return TextStyle(
                  fontSize: 9.5,
                  height: 1,
                  fontWeight: selected
                      ? FontWeight.w800
                      : FontWeight.w600,
                  color: selected
                      ? primaryGreen
                      : mutedText,
                );
              },
            ),
            iconTheme:
                WidgetStateProperty.resolveWith(
              (states) {
                final selected =
                    states.contains(
                  WidgetState.selected,
                );

                return IconThemeData(
                  size: selected ? 24 : 23,
                  color: selected
                      ? primaryGreen
                      : darkText,
                );
              },
            ),
          ),
          child: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onChanged,
            destinations: [
              for (int i = 0;
                  i < destinations.length;
                  i++)
                _buildDestination(
                  destinations[i],
                  selected: i == currentIndex,
                ),
            ],
          ),
        ),
      ),
    );
  }

  NavigationDestination _buildDestination(
    _NavigationDestinationData data, {
    required bool selected,
  }) {
    return NavigationDestination(
      icon: _DestinationIcon(
        icon: data.icon,
        showBadge: data.showBadge,
      ),
      selectedIcon: _DestinationIcon(
        icon: data.selectedIcon,
        showBadge: data.showBadge,
      ),
      label: data.label,
    );
  }
}

class _DestinationIcon extends StatelessWidget {
  final IconData icon;
  final bool showBadge;

  const _DestinationIcon({
    required this.icon,
    required this.showBadge,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon),
        if (showBadge)
          Positioned(
            right: -5,
            top: -3,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFD71920),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}

class _NavigationDestinationData {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool showBadge;

  const _NavigationDestinationData({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.showBadge = false,
  });
}