import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup1.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/model/user.dart';
import 'package:productiv_mobile/services/auth_services.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/image_widgets.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:productiv_mobile/widget/third_party_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool isLoading = false;
  bool obscureText = false;

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'please enter your email address';
    }
    if (!EmailValidator.validate(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'password must be longer than 6 characters';
    }
    return null;
  }

  void handleLogin() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
        // Future.delayed(const Duration(seconds: 3));
        // isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Future<void> loginUserWithEmailAndPassword() async {
  //   try {
  //     await FirebaseAuth.instance.signInWithEmailAndPassword(
  //         email: _emailController.text.trim(),
  //         password: _passwordController.text.trim());
  //     if (!mounted) return;
  //     AppSnackbar.show(context, 'Login Successful ✅');
  //     Get.to(const Navbar(),
  //         transition: Transition.fadeIn,
  //         duration: const Duration(milliseconds: 2000));

  //     // print(userCredential);
  //   } on FirebaseAuthException catch (e) {
  //     AppSnackbar.show(context, "$e");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarDividerColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        systemNavigationBarIconBrightness:
            dark ? Brightness.light : Brightness.dark));

    return Scaffold(
        body: SafeArea(
      child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            clipBehavior: Clip.none,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ImageWidgets(
                        fit: BoxFit.cover,
                        asset: dark ? logoDark : logoLight,
                        width: 120.w,
                        height: 120.h),
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                    width: double.infinity,
                    height: 450.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.h),
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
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
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.h),
                          Text(
                            'Welcome Back',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: dark
                                        ? AppColors.primary
                                        : AppColors.primaryDark),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'Sign in to continue',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .labelLarge
                                ?.copyWith(
                                  fontSize: 18.sp,
                                ),
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'Email Address',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18.sp,
                                    color: dark
                                        ? AppColors.primary
                                        : AppColors.primaryDark),
                          ),
                          SizedBox(height: 10.h),
                          Textformfield(
                            validator: _validateEmail,
                            icon: Icon(LucideIcons.mail,
                                color: dark
                                    ? AppColors.backgroundDark
                                    : AppColors.backgroundLight),
                            hint: 'you@example.com',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'Password',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18.sp,
                                    color: dark
                                        ? AppColors.primary
                                        : AppColors.primaryDark),
                          ),
                          SizedBox(height: 10.h),
                          Textformfield(
                            obscureText: false,
                            onIconPressed: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },
                            sIcon: Icon(switch (obscureText) {
                              true => Icons.visibility_off,
                              false => Icons.remove_red_eye,
                            }),
                            // validator: _validatePassword,
                            icon: Icon(
                              CupertinoIcons.lock_fill,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                            ),
                            hint: 'Password',
                            controller: _passwordController,
                            keyboardType: TextInputType.text,
                          ),
                          SizedBox(height: 3.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              AppTextButton(
                                  lightColor: AppColors.primary,
                                  darkColor: AppColors.primaryDark,
                                  title: 'Forgot Password?',
                                  onPressed: () {}),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          ActionButton(
                            isLoading: isLoading,
                            title: isLoading ? '' : 'Login',
                            onTap: () async {
                              try {
                                setState(() {
                                  isLoading = true;
                                });
                                AuthServices authService = AuthServices();
                                AuthUser? user = await authService
                                    .signInWithEmailAndPassword(
                                        _emailController.text.trim(),
                                        _passwordController.text.trim());
                                if (user != null) {
                                  if (!mounted) return;
                                  AppSnackbar.show(
                                      context, 'Login Successful ');
                                  Get.to(const Navbar(),
                                      transition: Transition.fadeIn,
                                      duration:
                                          const Duration(milliseconds: 2000));
                                } else {
                                  if (!mounted) return;
                                  AppSnackbar.show(context, 'Login Failed ❌');
                                }
                              } on FirebaseAuthException catch (e) {
                                AppSnackbar.show(context, "Error: $e");
                              } finally {
                                setState(() {
                                  isLoading = false;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text('- Or Continue With -',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleSmall
                          ?.copyWith(
                              color: dark
                                  ? AppColors.greyDark.withOpacity(0.9)
                                  : AppColors.greyLight.withOpacity(0.9))),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const ThirdPartyButton(asset: google, title: 'Google'),
                      SizedBox(height: 10.h),
                      const ThirdPartyButton(
                          asset: facebook, title: 'Facebook'),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: Theme.of(context).primaryTextTheme.labelLarge,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      AppTextButton(
                          lightColor: AppColors.primary,
                          darkColor: AppColors.primaryDark,
                          title: 'Sign Up',
                          onPressed: () {
                            Get.to(() => const SignUpPage1(),
                                transition: Transition.rightToLeft,
                                duration: const Duration(milliseconds: 500));
                          }),
                    ],
                  )
                ]),
          )),
    ));
  }
}
