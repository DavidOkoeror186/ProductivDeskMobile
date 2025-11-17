import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/services/auth_services.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textbutton.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  Future<void> logoutUserWithEmailAndPassword() async {
    try {
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;
      AppSnackbar.show(context, 'Logout successful!');
      Get.toNamed(AppRouter.login);
    } on FirebaseAuthException catch (e) {
      AppSnackbar.show(context, e.message ?? 'Error occurred');
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: ListView(children: [
          Padding(
            padding: EdgeInsets.only(top: 20.h, left: 20.w),
            child: Text(
              'Profile',
              style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                  ),
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [
                Positioned(
                  top: 20.h,
                  child: ClipPath(
                      clipper: ConcaveTopClipper(),
                      child: Stack(
                        children: [
                          Container(
                              height: MediaQuery.of(context).size.height,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight,
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 40.h, horizontal: 30.w),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 270.h),
                                      MePageContent(
                                          icon: Iconsax.user,
                                          title: 'My Profile',
                                          onPressed: () {
                                            Get.toNamed(AppRouter.profilePage);
                                          }),
                                      SizedBox(height: 30.h),
                                      MePageContent(
                                        icon: Iconsax.chart_1,
                                        title: 'Statistics',
                                        onPressed: () {},
                                      ),
                                      SizedBox(height: 30.h),
                                      MePageContent(
                                          icon: Iconsax.setting_2,
                                          title: 'Settings',
                                          onPressed: () {}),
                                      SizedBox(height: 30.h),
                                      MePageContent(
                                        icon: Iconsax.logout,
                                        title: 'Logout',
                                        onPressed: () {},
                                      ),
                                      SizedBox(height: 30.h),
                                    ]),
                              )),
                          Positioned(
                              top: 0,
                              child: BackdropFilter(
                                filter:
                                    ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
                                child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: MediaQuery.of(context).size.height,
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.7),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 350.w,
                                        height: 200.h,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            color: dark
                                                ? AppColors.backgroundDark
                                                : AppColors.backgroundLight,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                blurRadius: 3,
                                                offset: const Offset(0, 7),
                                              )
                                            ]),
                                        child: SingleChildScrollView(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                left: 20.w,
                                                right: 20.w,
                                                top: 30.h,
                                                bottom: 30.h),
                                            child: Column(
                                              children: [
                                                Text('Logging out?',
                                                    style: Theme.of(context)
                                                        .primaryTextTheme
                                                        .titleLarge
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: dark
                                                              ? AppColors
                                                                  .primaryDark
                                                              : AppColors
                                                                  .primary,
                                                        ),
                                                    textAlign:
                                                        TextAlign.center),
                                                SizedBox(height: 20.h),
                                                ActionButton(
                                                  title: 'Logout',
                                                  onTap: () async {
                                                    await AuthServices()
                                                        .signOut();
                                                  },
                                                ),
                                                SizedBox(height: 10.h),
                                                AppTextButton(
                                                  title: 'Cancel',
                                                  onPressed: () {
                                                    Get.back();
                                                  },
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    )),
                              )),
                        ],
                      )),
                ),
                Positioned(top: 50.h, left: 17.5.w, child: const ProfileCard()),
                Positioned(
                  top: 0.h,
                  left: 128.w,
                  child: const CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage(noUser),
                  ),
                )
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

class ConcaveTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Starting point (bottom-left corner)
    path.moveTo(0, size.height);

    // Bottom-right corner
    path.lineTo(size.width, size.height);

    // Right edge up to the concave curve start
    path.lineTo(size.width, 50);

    // Concave curve
    path.quadraticBezierTo(
      size.width / 2, 100,
      0, 50, // End point (top-left corner with offset for the curve)
    );

    // Close the path
    path.close();

    return path;
  }

  @override
  bool shouldReclip(ConcaveTopClipper oldClipper) => false;
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Container(
        width: 340.w,
        height: 250.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
            boxShadow: [
              BoxShadow(
                  color: AppColors.black.withOpacity(0.5),
                  blurRadius: 3,
                  offset: const Offset(5, 6)),
              BoxShadow(
                  color: AppColors.black.withOpacity(0.5),
                  blurRadius: 3,
                  offset: const Offset(-5, 3))
            ]),
        child: const Center(child: ProfileContent()));
  }
}

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Column(
      children: [
        SizedBox(
          height: 100.h,
        ),
        Text(
          'Chukwurah Praise',
          style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
              color: dark ? AppColors.primaryDark : AppColors.primary,
              fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10.h),
        Text(
          'Cinematographer',
          style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              fontSize: 18),
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Text(
                  '240',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                          fontWeight: FontWeight.w600),
                ),
                Text(
                  'Tasks Created',
                  style:
                      Theme.of(context).primaryTextTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                ),
              ],
            ),
            Container(
              height: 20.h,
              width: 1.w,
              decoration: BoxDecoration(
                  color: dark
                      ? AppColors.primaryDark.withOpacity(0.8)
                      : AppColors.primary.withOpacity(0.8)),
            ),
            Column(
              children: [
                Text(
                  '289',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                          fontWeight: FontWeight.w600),
                ),
                Text(
                  'Tasks Completed',
                  style:
                      Theme.of(context).primaryTextTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                )
              ],
            )
          ],
        ),
      ],
    );
  }
}

class MePageContent extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onPressed;
  const MePageContent(
      {super.key,
      required this.icon,
      required this.title,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 50.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 36,
              color: dark ? AppColors.primaryDark : AppColors.primary,
            ),
            SizedBox(width: 20.w),
            Text(
              title,
              style: Theme.of(context).primaryTextTheme.titleMedium,
            )
          ],
        ),
      ),
    );
  }
}
