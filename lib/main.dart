import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/localization_provider.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // A release build without an https hospital address must not run.
  if (!AppServices.addressIsSafe) {
    runApp(const _NotSetUpApp());
    return;
  }

  // Stay signed in: the sign-in is kept in the phone's secure storage.
  // A sign-in the server no longer accepts is removed (see refreshSession).
  final restored = await AppServices.authService.restoreSession();
  if (restored.isAuthenticated) {
    await AppServices.authService.refreshSession();
  }

  runApp(
    const AppLocalizationRoot(
      child: HargeisaHospitalApp(),
    ),
  );
}

class _NotSetUpApp extends StatelessWidget {
  const _NotSetUpApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'This version of the app is not set up with a secure hospital address (https). '
              'Please install the app from the official store.\n\n'
              'Noocan abka looma dejin cinwaan ammaan ah oo isbitaal (https). '
              'Fadlan abka ka soo deji dukaanka rasmiga ah.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
