import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/app.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/onboarding.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeAuthRepository implements AuthRepository {
  final calls = <String>[];
  AuthFailure? failWith;

  @override
  Future<void> signIn({required String email, required String password}) async {
    calls.add('signIn:$email');
    if (failWith != null) throw failWith!;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

Future<Widget> app(FakeAuthRepository repo, {Map<String, Object> prefs = const {}}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sp),
      authRepositoryProvider.overrideWithValue(repo),
      authStateProvider.overrideWith((ref) => Stream<User?>.value(null)),
    ],
    child: ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, _) => GetMaterialApp(theme: AppTheme.lightTheme, home: const AuthGate()),
    ),
  );
}

void main() {
  testWidgets('signed-out first launch shows onboarding; finishing it shows login', (tester) async {
    await tester.pumpWidget(await app(FakeAuthRepository()));
    await tester.pumpAndSettle();
    expect(find.byType(Onboarding), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('returning signed-out user goes straight to login', (tester) async {
    await tester.pumpWidget(await app(FakeAuthRepository(), prefs: {'onboardingSeen': true}));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('login validates before calling Firebase', (tester) async {
    final repo = FakeAuthRepository();
    await tester.pumpWidget(await app(repo, prefs: {'onboardingSeen': true}));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log in'));
    await tester.pump();
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(repo.calls, isEmpty);

    await tester.enterText(find.byType(TextFormField).at(0), 'ada@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(repo.calls, ['signIn:ada@example.com']);
  });

  testWidgets('login shows the friendly error from the repository', (tester) async {
    final repo = FakeAuthRepository()..failWith = const AuthFailure('Email or password is incorrect.');
    await tester.pumpWidget(await app(repo, prefs: {'onboardingSeen': true}));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'ada@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrongpw');
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Email or password is incorrect.'), findsOneWidget);
  });

  test('theme choice persists', () async {
    SharedPreferences.setMockInitialValues({'thememode': 'dark'});
    final sp = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(sp)]);
    addTearDown(container.dispose);
    expect(container.read(themeModeProvider), ThemeMode.dark);
  });
}
