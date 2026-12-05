import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/localization_provider.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    // Wrap the very root of your app here!
    const AppLocalizationRoot(
      child: HargeisaHospitalApp(),
    ),
  );
}