import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MePage extends StatelessWidget {
  const MePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? AppColors.primaryDark : AppColors.primary,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
                    child: Container(
                        height: MediaQuery.of(context).size.height,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 30.h, horizontal: 30.w),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 250.h),
                                MePageContent(
                                    icon: Iconsax.user,
                                    title: 'My Profile',
                                    onPressed: () {
                                      Get.toNamed(AppRouter.profilePage);
                                    }),
                                SizedBox(height: 20.h),
                                MePageContent(
                                  icon: Iconsax.chart_1,
                                  title: 'Statistics',
                                  onPressed: () {},
                                ),
                                SizedBox(height: 20.h),
                                MePageContent(
                                    icon: Iconsax.setting_2,
                                    title: 'Settings',
                                    onPressed: () {
                                      Get.toNamed(AppRouter.settings);
                                    }),
                                SizedBox(height: 20.h),
                                MePageContent(
                                  icon: Iconsax.logout,
                                  title: 'Logout',
                                  onPressed: () {
                                    Get.toNamed(AppRouter.logout);
                                  },
                                ),
                                // SizedBox(height: 20.h),
                              ]),
                        )),
                  ),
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
    return Material(
      borderRadius: BorderRadius.circular(10.r),
      color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
      child: Ink(
        width: MediaQuery.of(context).size.width,
        height: 60.h,
        decoration: BoxDecoration(
            // color: dark ? AppColors.greyDark : AppColors.greyLight,
            borderRadius: BorderRadius.circular(10.r)),
        child: InkWell(
          borderRadius: BorderRadius.circular(10.r),
          splashFactory: InkRipple.splashFactory,
          splashColor: dark
              ? AppColors.greyDark.withOpacity(0.5)
              : AppColors.greyDark.withOpacity(0.5),
          // behavior: HitTestBehavior.opaque,
          onTap: onPressed,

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
      ),
    );
  }
}
