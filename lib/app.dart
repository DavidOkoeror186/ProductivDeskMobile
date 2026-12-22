import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/onboarding.dart';
import 'package:productiv_mobile/features/shell/app_shell.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/theme/theme.dart';
import 'package:productiv_mobile/widget/brand_mark.dart';

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ProductivDesk',
        themeMode: themeMode,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: const AuthGate(),
      ),
    );
  }
}

/// Chooses the root screen from auth state. Screens never navigate after
/// signing in, signing up or signing out: when the uid changes, anything
/// pushed on top of the root (login, sign-up, settings...) is popped and the
/// root swaps to the right screen.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(currentUidProvider, (previous, next) {
      if (previous != next) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    final auth = ref.watch(authStateProvider);
    return auth.when(
      loading: () => const _Splash(),
      error: (_, __) => const LoginPage(),
      data: (user) {
        if (user != null) return const AppShell();
        return ref.watch(onboardingSeenProvider) ? const LoginPage() : const Onboarding();
      },
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = scheme.brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BrandMark(size: 132),
                const SizedBox(height: 18),
                Text.rich(
                  TextSpan(children: [
                    const TextSpan(text: 'Productiv'),
                    TextSpan(text: 'Desk', style: TextStyle(color: dark ? AppColors.linkDark : AppColors.link)),
                  ]),
                  style: TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w600, letterSpacing: -0.6, height: 1, color: scheme.onSurface),
                ),
                const SizedBox(height: 18),
                Text('Get things done, together.', style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 64,
            child: Center(
              child: SizedBox(
                width: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(minHeight: 4, backgroundColor: scheme.outline),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
