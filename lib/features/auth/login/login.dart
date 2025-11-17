
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/model/user.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/services/auth_services.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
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
          padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 70.h),
          child: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Text('ProductivDesk',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .headlineLarge
                                ?.copyWith(
                                    fontFamily: 'Righteous',
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary),
                            textAlign: TextAlign.center),
                        SizedBox(height: 18.h),
                        Text(
                          'Task Management App',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w400),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 40.h),
                        Text(
                          'Login to your account',
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25.h),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Textformfield(
                          validator: _validateEmail,
                          icon: Icon(LucideIcons.mail,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight),
                          hint: 'Email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 30.h),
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
                                title: 'Forgot Password?', onPressed: () {}),
                          ],
                        ),
                        SizedBox(height: 30.h),
                        ActionButton(
                            //  isLodaing: isLoading,
                            title: 'Login',
                            onTap: () async {
                             try {
                                setState(() {
                                  isLoading = true;
                                });
                                AuthServices authService = AuthServices();
                                AuthUser? user =
                                    await authService.signInWithEmailAndPassword(
                                        _emailController.text.trim(),
                                        _passwordController.text.trim());
                                if (user != null) {
                                  if (!mounted) return;
                                  AppSnackbar.show(
                                      context, 'Login Successful ✅');
                                  Get.to(const Navbar(),
                                      transition: Transition.fadeIn,
                                      duration:
                                          const Duration(milliseconds: 2000));
                                } else {
                                  if (!mounted) return;
                                  AppSnackbar.show(
                                      context, 'Login Failed ❌');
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
                  SizedBox(height: 30.h),
                  Text('- Or -',
                      style: Theme.of(context).primaryTextTheme.titleSmall),
                  SizedBox(height: 30.h),
                  Column(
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
                    children: [
                      Text(
                        "Don't have an account?",
                        style: Theme.of(context).primaryTextTheme.labelLarge,
                      ),
                      AppTextButton(
                          title: 'Sign Up',
                          onPressed: () {
                            Get.toNamed(AppRouter.signup1);
                          }),
                    ],
                  )
                ]),
          )),
    ));
  }
}
