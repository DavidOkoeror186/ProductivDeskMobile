import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/app.dart';
import 'package:productiv_mobile/firebase_options.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final results = await Future.wait([
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    SharedPreferences.getInstance(),
  ]);
  runApp(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(results[1] as SharedPreferences),
    ],
    child: const MainApp(),
  ));
}
