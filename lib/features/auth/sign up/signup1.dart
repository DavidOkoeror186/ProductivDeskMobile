import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/home/profile/profile_pic_upload.dart';
import 'package:productiv_mobile/router/get.router.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:flutter/services.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textbutton.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:productiv_mobile/widget/third_party_button.dart';
import 'package:uuid/uuid.dart';

class SignUpPage1 extends StatefulWidget {
  const SignUpPage1({super.key});

  @override
  State<SignUpPage1> createState() => _SignUpPage1State();
}

class _SignUpPage1State extends State<SignUpPage1> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final uuid = const Uuid();
  DateTime dateOfBirth = DateTime.now();
  String? selectedGender;

  void _selectDateOfBirth() {
    picker.DatePicker.showDatePicker(context,
        minTime: DateTime.now().subtract(const Duration(days: 365 * 50)),
        maxTime: DateTime.now(),
        currentTime: DateTime.now(),
        onConfirm: (DateTime selectedDate) => setState(() {
             selectedDate != null ? dateOfBirth = selectedDate : DateTime.now();
            }),
        theme: _getThemeForDatePicker());
  }

  picker.DatePickerTheme _getThemeForDatePicker() {
    final dark = HelperFunctions.isDarkMode(context);
    return picker.DatePickerTheme(
        itemStyle: Theme.of(context)
            .primaryTextTheme
            .titleLarge!
            .copyWith(color: dark ? AppColors.white : AppColors.black),
        cancelStyle: Theme.of(context).primaryTextTheme.titleMedium!.copyWith(
            color: dark ? AppColors.secondaryDark : AppColors.secondary),
        doneStyle: Theme.of(context)
            .primaryTextTheme
            .titleMedium!
            .copyWith(color: dark ? AppColors.primaryDark : AppColors.primary),
        backgroundColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select Date';
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month]}-${date.day.toString().padLeft(2, '0')}-${date.year}';
  }

  @override
  void dispose() {
    // Clean up controllers
    _emailController.dispose();
    _firstNameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> gender = ['Male', 'Female', 'Rather not say'];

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
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
          top: 20.h,
        ),
        child: SingleChildScrollView(
            child: Column(children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 15),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Icon(LucideIcons.arrowLeft,
                            color: dark ? AppColors.black : AppColors.white)),
                  ),
                ),
                SizedBox(height: 5.h),
                Center(
                    child: Column(children: [
                  Text('ProductivDesk',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .headlineLarge
                          ?.copyWith(
                              fontFamily: 'Righteous',
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary)),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text('Task Management App',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w400)),
                  SizedBox(height: 20.h),
                  Text('Create your account',
                      style: Theme.of(context).primaryTextTheme.titleMedium)
                ])),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                          width: 160.w,
                          height: 55.h,
                          child: Textformfield(
                            validator: (val) =>
                                val!.isEmpty ? 'Enter your first name' : null,
                            icon: Icon(
                              LucideIcons.idCard,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                            ),
                            hint: 'First Name',
                            controller: _firstNameController,
                          )),
                      SizedBox(
                          width: 180.w,
                          height: 55.h,
                          child: Textformfield(
                            validator: (val) =>
                                val!.isEmpty ? 'Enter your last name' : null,
                            icon: Icon(
                              LucideIcons.idCard,
                              color: dark
                                  ? AppColors.backgroundDark
                                  : AppColors.backgroundLight,
                            ),
                            hint: 'Last Name',
                            controller: _lastNameController,
                          )),
                    ]),
                SizedBox(
                  height: 20.h,
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Material(
                        color: dark
                            ? AppColors.backgroundDark
                            : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(10.r),
                        child: Ink(
                          width: 160.w,
                          height: 55.h,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: dark
                                      ? AppColors.greyDark
                                      : AppColors.greyLight),
                              borderRadius: BorderRadius.circular(20.r)),
                          child: InkWell(
                            onTap: () {
                              _selectDateOfBirth();
                            },
                            splashColor: dark
                                ? AppColors.greyDark.withOpacity(0.5)
                                : AppColors.greyLight.withOpacity(0.5),
                            splashFactory: InkRipple.splashFactory,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 10.w,
                                  right: 40.w,
                                  top: 3.h,
                                  bottom: 3.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Date of Birth',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .labelSmall
                                          ?.copyWith(
                                              color: dark
                                                  ? AppColors.greyDark
                                                  : AppColors.greyLight)),
                                  SizedBox(height: 3.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      Text(_formatDate(dateOfBirth),
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .labelMedium)
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      CustomDropdown(
                        topTitle: true,
                        items: gender,
                        title: 'Gender',
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            selectedGender = newValue;
                          }
                        },
                      )
                    ]),
                SizedBox(height: 20.h),
                Textformfield(
                  validator: (val) =>
                      val!.isEmpty ? 'Enter an email address' : null,
                  keyboardType: TextInputType.emailAddress,
                  icon: Icon(LucideIcons.mail,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Email Address',
                  controller: _emailController,
                ),
                SizedBox(height: 20.h),
                Textformfield(
                  validator: (val) =>
                      val!.length < 6 ? 'Enter a password 6+ chars long' : null,
                  keyboardType: TextInputType.text,
                  icon: Icon(LucideIcons.lock,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Password',
                  controller: _passwordController,
                ),
                SizedBox(height: 20.h),
                Textformfield(
                  validator: (val) => val! != _passwordController.text.trim()
                      ? "Password does not match"
                      : null,
                  keyboardType: TextInputType.text,
                  icon: Icon(LucideIcons.lock,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Confirm Password',
                  controller: _confirmPasswordController,
                ),
                SizedBox(height: 20.h),
                ActionButton(
                  title: 'Continue',
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      Get.to(() => ProfilePicUploadPage(
                            id: uuid.v7(),
                            firstName: _firstNameController.text.trim(),
                            lastName: _lastNameController.text.trim(),
                            doB: dateOfBirth,
                            gender: selectedGender!,
                            emailAddress: _emailController.text.trim(),
                            password: _passwordController.text,
                            confirmPassword: _confirmPasswordController.text,
                          ));
                    } else {
                      AppSnackbar.show(
                          context, 'Please fill all fields correctly');
                    }
                  },
                ),
                SizedBox(height: 20.h),
                Text('- Or Register with -',
                    style: Theme.of(context).primaryTextTheme.titleSmall),
                SizedBox(height: 30.h),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const ThirdPartyButton(
                      asset: google,
                      title: 'Google',
                    ),
                    SizedBox(height: 10.h),
                    const ThirdPartyButton(
                      asset: facebook,
                      title: 'Facebook',
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: Theme.of(context).primaryTextTheme.labelLarge,
                    ),
                    AppTextButton(
                        title: 'Login',
                        onPressed: () {
                          Get.toNamed(AppRouter.login);
                        }),
                  ],
                )
              ],
            ),
          )
        ])),
      ),
    ));
  }
}
