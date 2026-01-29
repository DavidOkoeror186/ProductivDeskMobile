import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/onboarding/onboarding.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/theme/theme.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? child) {
        return Consumer(
          builder: (context, ref, _){
            final themeMode = ref.watch(themeModeProvider);
            return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ProductivDesk App',
          themeMode: themeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          initialRoute: '/',
          
          home: StreamBuilder(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                          dark ? AppColors.primaryDark : AppColors.primary),
                    ),
                  );
                }
                if (snapshot.data == null) {
                  return const Onboarding();
                }
                return const Navbar();
              }),
          
          getPages: AppRouter.routes,
        );
          }
        );
      },
    );
  }
}
