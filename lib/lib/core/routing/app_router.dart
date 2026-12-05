import 'package:flutter/material.dart';

import 'package:hargeisa_app/appointments/appointments_page.dart';
import 'package:hargeisa_app/auth/auth_page.dart';
import 'package:hargeisa_app/health.dart';
import 'package:hargeisa_app/home/home_page.dart';

abstract final class AppRoutes {
  static const String auth = '/auth';
  static const String home = '/home';
  static const String appointments = '/appointments';
  static const String health = '/health';
}

abstract final class AppRouter {
  static const String initialRoute =
      AppRoutes.home;

  static Map<String, WidgetBuilder> get routes {
    return <String, WidgetBuilder>{
      AppRoutes.auth: (context) {
        void finishAuthentication() {
          final navigator =
              Navigator.of(context);

          if (navigator.canPop()) {
            navigator.pop();
            return;
          }

          navigator.pushNamedAndRemoveUntil(
            AppRoutes.home,
            (route) => false,
          );
        }

        return AuthPage(
          onAuthenticated:
              finishAuthentication,
          onGuest:
              finishAuthentication,
        );
      },

      AppRoutes.home: (context) {
        return HomePage(
          onOpenAppointments: ({String? action}) {
            goToAppointments(context);
          },
          onOpenNotifications: () {
            _showUnavailable(
              context,
              'Notifications',
            );
          },
          onOpenDoctors: ({String? action}) {
            _showUnavailable(
              context,
              'Doctors',
            );
          },
          onOpenDepartments: ({String? action}) {
            _showUnavailable(
              context,
              'Departments',
            );
          },
          onOpenProfile: () {
            _showUnavailable(
              context,
              'Profile',
            );
          },
          onLogin: () {
            goToAuth(context);
          },
          onRegister: () {
            goToAuth(context);
          },
        );
      },

      AppRoutes.appointments: (context) {
        return const AppointmentsPage();
      },

      AppRoutes.health: (context) {
        return const HealthPage();
      },
    };
  }

  static Route<dynamic> onUnknownRoute(
    RouteSettings settings,
  ) {
    return MaterialPageRoute<dynamic>(
      settings: settings,
      builder: (context) {
        return UnknownRoutePage(
          attemptedRoute: settings.name,
        );
      },
    );
  }

  static Future<T?> push<T>(
    BuildContext context,
    String route, {
    Object? arguments,
  }) {
    return Navigator.of(context).pushNamed<T>(
      route,
      arguments: arguments,
    );
  }

  static Future<T?> pushReplacement<T, TO>(
    BuildContext context,
    String route, {
    Object? arguments,
    TO? result,
  }) {
    return Navigator.of(context)
        .pushReplacementNamed<T, TO>(
      route,
      arguments: arguments,
      result: result,
    );
  }

  static Future<T?> pushAndRemoveUntil<T>(
    BuildContext context,
    String route, {
    Object? arguments,
  }) {
    return Navigator.of(context)
        .pushNamedAndRemoveUntil<T>(
      route,
      (route) => false,
      arguments: arguments,
    );
  }

  static void pop<T>(
    BuildContext context, [
    T? result,
  ]) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop<T>(result);
    }
  }

  static Future<bool> maybePop(
    BuildContext context,
  ) {
    return Navigator.of(context).maybePop();
  }

  static bool canPop(
    BuildContext context,
  ) {
    return Navigator.of(context).canPop();
  }

  static Future<T?> goHome<T>(
    BuildContext context,
  ) {
    return pushAndRemoveUntil<T>(
      context,
      AppRoutes.home,
    );
  }

  static Future<T?> goToAuth<T>(
    BuildContext context,
  ) {
    if (ModalRoute.of(context)?.settings.name ==
        AppRoutes.auth) {
      return Future<T?>.value(null);
    }

    return push<T>(
      context,
      AppRoutes.auth,
    );
  }

  static Future<T?> goToAppointments<T>(
    BuildContext context,
  ) {
    return push<T>(
      context,
      AppRoutes.appointments,
    );
  }

  static Future<T?> goToHealth<T>(
    BuildContext context,
  ) {
    return push<T>(
      context,
      AppRoutes.health,
    );
  }

  static bool containsRoute(
    String route,
  ) {
    return routes.containsKey(route);
  }

  static void _showUnavailable(
    BuildContext context,
    String feature,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '$feature will be connected soon.',
          ),
          behavior:
              SnackBarBehavior.floating,
        ),
      );
  }
}

class UnknownRoutePage
    extends StatelessWidget {
  final String? attemptedRoute;

  const UnknownRoutePage({
    super.key,
    this.attemptedRoute,
  });

  static const Color green =
      Color(0xFF009E49);

  static const Color darkGreen =
      Color(0xFF007A38);

  static const Color lightGreen =
      Color(0xFFEAF7EF);

  static const Color darkText =
      Color(0xFF17212A);

  static const Color secondaryText =
      Color(0xFF687780);

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF7FAF8),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  padding:
                      const EdgeInsets.all(5),
                  decoration:
                      BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(
                      25,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withValues(
                          alpha: 0.05,
                        ),
                        blurRadius: 22,
                        offset:
                            const Offset(
                          0,
                          8,
                        ),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'asset/logo/image.png',
                    fit:
                        BoxFit.contain,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return const Icon(
                        Icons
                            .local_hospital_rounded,
                        color: green,
                        size: 44,
                      );
                    },
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                const Text(
                  'Page Not Found',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    color: darkText,
                    fontSize: 24,
                    fontWeight:
                        FontWeight.w900,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text(
                  'The page you are looking for does not exist or is not available yet.',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    color:
                        secondaryText,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                if (attemptedRoute != null &&
                    attemptedRoute!
                        .trim()
                        .isNotEmpty) ...[
                  const SizedBox(
                    height: 14,
                  ),
                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration:
                        BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                      border:
                          Border.all(
                        color: Colors.black
                            .withValues(
                          alpha: 0.05,
                        ),
                      ),
                    ),
                    child: Text(
                      attemptedRoute!,
                      style:
                          const TextStyle(
                        color:
                            secondaryText,
                        fontSize: 10,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ),
                ],
                const SizedBox(
                  height: 24,
                ),
                SizedBox(
                  width: 190,
                  height: 49,
                  child:
                      ElevatedButton.icon(
                    onPressed: () {
                      AppRouter.goHome(
                        context,
                      );
                    },
                    icon:
                        const Icon(
                      Icons
                          .home_rounded,
                      size: 19,
                    ),
                    label:
                        const Text(
                      'Back to Home',
                    ),
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          green,
                      foregroundColor:
                          Colors.white,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          15,
                        ),
                      ),
                      textStyle:
                          const TextStyle(
                        fontSize: 11,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 13,
                    vertical: 8,
                  ),
                  decoration:
                      BoxDecoration(
                    color:
                        lightGreen,
                    borderRadius:
                        BorderRadius.circular(
                      11,
                    ),
                  ),
                  child:
                      const Text(
                    'Hargeisa Group Hospital',
                    style:
                        TextStyle(
                      color:
                          darkGreen,
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}