import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/services/auth_services.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  OverlayEntry? _logoutOverlay;
  final AuthServices _authServies = AuthServices();

  void showLogoutOverlay(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    _logoutOverlay = OverlayEntry(builder: (context) {
      return Stack(
        children: [
          GestureDetector(
            onTap: () {
              _removeOverlay();
            },
            child: AnimatedOpacity(
              opacity: 0.5,
              duration: const Duration(seconds: 2),
              child: Container(
                height: double.infinity,
                width: double.infinity,
                color: Colors.black,
              ),
            ),
          ),
          Center(
              child: Container(
            width: 300.w,
            height: 180.h,
            decoration: BoxDecoration(
                color:
                    dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(30.r)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Are you sure you want to logout?',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleLarge
                        ?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: dark
                                ? AppColors.backgroundLight
                                : AppColors.backgroundDark),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'You can always sign back in later.',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(
                            color: dark
                                ? AppColors.backgroundLight.withOpacity(0.5)
                                : AppColors.backgroundDark.withOpacity(0.5)),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 100.w,
                        height: 40.h,
                        child: ActionButton(
                          onTap: () => _removeOverlay(),
                          title: 'Cancel',
                          color: dark
                              ? AppColors.greyDark.withOpacity(0.5)
                              : AppColors.greyLight.withOpacity(0.5),
                        ),
                      ),
                      SizedBox(
                        width: 100.w,
                        height: 40.h,
                        child: ActionButton(
                          onTap: () async {
                            _removeOverlay();
                            await _authServies.signOut();
                            Get.toNamed(AppRouter.login);
                          },
                          title: 'Logout',
                          color: dark ? AppColors.warmRed : AppColors.warmRed
                            ..withOpacity(0.5),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ))
        ],
      );
    });
    Overlay.of(context, rootOverlay: true).insert(_logoutOverlay!);
  }

  void _removeOverlay() {
    _logoutOverlay?.remove();
    _logoutOverlay = null;
  }

  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    String name = user?.displayName ?? 'User';
    // List<String> parts = name.split('');
    // String firstName = parts[0];
    // String lastName = parts[1];
    // String firstNameMain = toSentenceCase(firstName);
    // String lastNameMain = toSentenceCase(lastName);
    // String displayName = '$firstNameMain +  $lastNameMain';
    final dark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 20.h, left: 20.w),
              child: Text(
                'Account',
                style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                      color: dark ? AppColors.primaryDark : AppColors.primary,
                    ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50.h),
                    const Align(
                        alignment: Alignment.center, child: ProfileCard()),
                    SizedBox(height: 30.h),
                    Padding(
                      padding: EdgeInsets.only(left: 20.w, right: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'GENERAL',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleSmall
                                ?.copyWith(
                                  color: dark
                                      ? AppColors.greyLight
                                      : AppColors.greyDark,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          SizedBox(height: 10.h),
                          MePageContent(
                            icon: MdiIcons.accountOutline,
                            title: 'My Profile',
                            subTitle: "View and edit your profile",
                            onPressed: () {
                              Get.toNamed(AppRouter.profilePage);
                            },
                          ),
                          SizedBox(height: 20.h),
                          MePageContent(
                            icon: MdiIcons.chartBoxOutline,
                            title: 'Statistics',
                            subTitle: "View your activity stats",
                            onPressed: () {
                              AppSnackbar.show(context, "Coming soon!");
                            },
                          ),
                          SizedBox(height: 20.h),
                          MePageContent(
                            icon: MdiIcons.cogOutline,
                            title: 'Settings',
                            subTitle: "Manage your preferences",
                            onPressed: () {
                              Get.toNamed(AppRouter.settings);
                            },
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'SUPPORT',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleSmall
                                ?.copyWith(
                                  color: dark
                                      ? AppColors.greyLight
                                      : AppColors.greyDark,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          SizedBox(height: 10.h),
                          MePageContent(
                            icon: MdiIcons.headset,
                            title: 'Help Cantre',
                            subTitle: "Get assistance and find FAQs",
                            onPressed: () {
                              AppSnackbar.show(context, "Coming soon!");
                            },
                          ),
                          SizedBox(height: 10.h),
                          MePageContent(
                            icon: MdiIcons.applicationOutline,
                            title: 'About',
                            subTitle: "App info and versions",
                            onPressed: () {
                              AppSnackbar.show(context, "Coming soon!");
                            },
                          ),
                          SizedBox(height: 15.h),
                          ActionButton(
                            onTap: () {
                              showLogoutOverlay(context);
                            },
                            title: 'Logout',
                            icon: MdiIcons.logout,
                            iconPresent: true,
                            color: dark
                                ? AppColors.warmRed
                                : AppColors.warmRed.withOpacity(0.9),
                          ),
                          SizedBox(height: 10.h)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // Positioned(
        //   top: 100.h,
        //   left: 17.5.w,
        //   child: const ProfileCard(),
        // ),

        /// Profile Picture
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          clipBehavior: Clip.none,
          width: 340.w,
          height: 250.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
            boxShadow: [
              BoxShadow(
                color: dark
                    ? AppColors.black.withOpacity(0.3)
                    : AppColors.greyLight.withOpacity(0.3),
                blurRadius: 10.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: const Center(child: ProfileContent()),
        ),
        // Position the avatar directly on the card
        Positioned(
          top: -50.h, // Half outside, half inside
          left: (340.w / 2) - 70.w, // Center horizontally
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    dark ? AppColors.backgroundDark : AppColors.backgroundLight,
                width: 5.w,
              ),
            ),
            child: CircleAvatar(
              radius: 70.r,
              backgroundColor: dark ? AppColors.greyDark : AppColors.greyLight,
              backgroundImage: const AssetImage(noUser),
            ),
          ),
        ),
      ],
    );
  }
}

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});

  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    String name = user?.displayName ?? 'User';
    String? email = user?.email;
    // List<String> parts = name.split('');
    // String firstName = parts[0];
    // String lastName = parts[1];
    // String firstNameMain = toSentenceCase(firstName);
    // String lastNameMain = toSentenceCase(lastName);
    // String displayName = '$firstNameMain $lastNameMain';

    final dark = HelperFunctions.isDarkMode(context);

    return Column(
      children: [
        SizedBox(height: 100.h),
        Text(
          name,
          style: Theme.of(context).primaryTextTheme.titleLarge?.copyWith(
                color: dark ? AppColors.primaryDark : AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 10.h),
        Text(
          email ?? 'No email',
          style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
                fontSize: 18,
              ),
        ),
        SizedBox(height: 20.h),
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
                        color: dark ? AppColors.primaryDark : AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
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
              color: dark
                  ? AppColors.primaryDark.withOpacity(0.8)
                  : AppColors.primary.withOpacity(0.8),
            ),
            Column(
              children: [
                Text(
                  '289',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .titleMedium
                      ?.copyWith(
                        color: dark ? AppColors.primaryDark : AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  'Tasks Completed',
                  style:
                      Theme.of(context).primaryTextTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class MePageContent extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subTitle;
  final VoidCallback onPressed;
  final Color? color;
  final Color? textColor;

  const MePageContent({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    this.color,
    this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Material(
      borderRadius: BorderRadius.circular(10.r),
      color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
      child: Ink(
        height: 60.h,
        child: InkWell(
          borderRadius: BorderRadius.circular(10.r),
          splashFactory: InkRipple.splashFactory,
          splashColor: AppColors.greyDark.withOpacity(0.5),
          onTap: onPressed,
          child: Row(
            children: [
              SizedBox(width: 10.w),
              Icon(
                icon,
                size: 36,
                color:
                    color ?? (dark ? AppColors.primaryDark : AppColors.primary),
              ),
              SizedBox(width: 20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleMedium
                        ?.copyWith(
                          color: textColor ??
                              (dark
                                  ? AppColors.backgroundLight
                                  : AppColors.backgroundDark),
                        ),
                  ),
                  Text(
                    subTitle,
                    style: Theme.of(context)
                        .primaryTextTheme
                        .titleSmall
                        ?.copyWith(
                          color:
                              dark ? AppColors.greyDark : AppColors.greyLight,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
