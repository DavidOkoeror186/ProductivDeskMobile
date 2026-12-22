// Renders the auth screens to PNGs for a quick visual check:
//   flutter test test/preview --update-goldens
@Tags(['preview'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/login/forgot_password.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/onboarding.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup1.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> loadFonts() async {
  final poppins = FontLoader('Poppins');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    poppins.addFont(Future.value(ByteData.sublistView(File('assets/fonts/Poppins-$w.ttf').readAsBytesSync())));
  }
  await poppins.load();
  // Lucide icons ship as a font inside the package.
  final lucide = File('${Directory.current.path}/.dart_tool/package_config.json').readAsStringSync();
  final m = RegExp(r'"name":\s*"lucide_icons_flutter",\s*"rootUri":\s*"([^"]+)"').firstMatch(lucide);
  if (m != null) {
    final root = Uri.parse(m.group(1)!).toFilePath();
    final dir = Directory(root.startsWith('/') ? root : '${Directory.current.path}/.dart_tool/$root');
    final ttf = dir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.ttf'));
    for (final f in ttf) {
      final family = 'packages/lucide_icons_flutter/${f.uri.pathSegments.last.replaceAll('.ttf', '')}';
      final loader = FontLoader(family)..addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
      await loader.load();
    }
  }
}

void main() {
  setUpAll(loadFonts);

  final screens = <String, Widget>{
    'onboarding': const Onboarding(),
    'login': const LoginPage(),
    'signup': const SignUpPage1(),
    'forgot': const ForgotPasswordPage(),
  };

  for (final dark in [false, true]) {
    for (final e in screens.entries) {
      testWidgets('${e.key} ${dark ? 'dark' : 'light'}', (tester) async {
        tester.view.physicalSize = const Size(1170, 2532);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues({});
        final sp = await SharedPreferences.getInstance();
        await tester.pumpWidget(ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(sp)],
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, _) => GetMaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: dark ? ThemeMode.dark : ThemeMode.light,
              home: e.value,
            ),
          ),
        ));
        await tester.pumpAndSettle();
        await expectLater(find.byType(GetMaterialApp),
            matchesGoldenFile('../../build/preview/${e.key}_${dark ? 'dark' : 'light'}.png'));
      });
    }
  }
}
