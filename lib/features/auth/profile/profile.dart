import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/auth/controllers/navbar_controller.dart';
import 'package:productiv_mobile/provider/profile_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/customdropdown.dart';
import 'package:productiv_mobile/widget/textformfield.dart';

class ProfilePage extends ConsumerStatefulWidget {
  
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneNumberController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;

  void updateProfile() {
    if (_formKey.currentState!.validate()) {
      AppSnackbar.show(context, "Profile updated successfully!");
      Get.back();
    } else {
      AppSnackbar.show(context, "Please, fill all fields correctly.");
    }
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85);
      if (image != null) {
        final file = File(image.path);

        if (await file.exists()) {
          setState(() {
            selectedImage = file;
          });
          if (mounted) {
            AppSnackbar.show(context, "Image selected");
          }
        } else {
          if (mounted) {
            AppSnackbar.show(context, "File does not exist!");
          }
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "$e");
      }
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85);
      if (image != null) {
        final file = File(image.path);

        if (await file.exists()) {
          setState(() {
            selectedImage = file;
          });
          if (mounted) {
            AppSnackbar.show(context, "Image selected");
          }
        } else {
          if (mounted) {
            AppSnackbar.show(context, "File does not exist!");
          }
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.show(context, "$e");
      }
    }
  }

  void _showBottomSheet() {
    final dark = HelperFunctions.isDarkMode(context);
    showModalBottomSheet(
        showDragHandle: true,
        backgroundColor:
            dark ? AppColors.backgroundDark : AppColors.backgroundLight,
        context: context,
        builder: (context) {
          return SizedBox(
            height: 250.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Choose image source',
                    style: Theme.of(context).primaryTextTheme.titleLarge,
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(30.r),
                        child: Ink(
                          width: 100.w,
                          height: 100.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.r),
                              border: Border.all(
                                  color: dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark,
                                  width: 0.5.w)),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30.r),
                            splashFactory: InkRipple.splashFactory,
                            onTap: () {
                              _pickImageFromCamera();
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 12.h),
                              child: Column(
                                children: [
                                  Icon(LucideIcons.camera,
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark),
                                          SizedBox(height: 20.h),
                                  Text('Camera',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium)
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(30.r),
                        child: Ink(
                          width: 100.w,
                          height: 100.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.r),
                              border: Border.all(
                                  color: dark
                                      ? AppColors.backgroundLight
                                      : AppColors.backgroundDark,
                                  width: 0.5.w)),
                          child: InkWell(
                            splashFactory: InkRipple.splashFactory,
                            borderRadius: BorderRadius.circular(30.r),
                            onTap: () {
                              _pickImageFromGallery();
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 12.h),
                              child: Column(
                                children: [
                                  Icon(LucideIcons.image,
                                      color: dark
                                          ? AppColors.backgroundLight
                                          : AppColors.backgroundDark),
                                  SizedBox(height: 20.h),
                                  Text('Photos',
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium)
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final profileNotifier = ref.watch(profileNotifierProvider);
    final navController = Get.put(NavbarController());
    final dark = HelperFunctions.isDarkMode(context);
    List<String> countryItem = [
      "Afghanistan",
      "Albania",
      "Algeria",
      "Andorra",
      "Angola",
      "Antigua and Barbuda",
      "Argentina",
      "Armenia",
      "Australia",
      "Austria",
      "Azerbaijan",
      "Bahamas",
      "Bahrain",
      "Bangladesh",
      "Barbados",
      "Belarus",
      "Belgium",
      "Belize",
      "Benin",
      "Bhutan",
      "Bolivia",
      "Bosnia and Herzegovina",
      "Botswana",
      "Brazil",
      "Brunei",
      "Bulgaria",
      "Burkina Faso",
      "Burundi",
      "Cabo Verde",
      "Cambodia",
      "Cameroon",
      "Canada",
      "Central African Republic",
      "Chad",
      "Chile",
      "China",
      "Colombia",
      "Comoros",
      "Congo (Congo-Brazzaville)",
      "Costa Rica",
      "Croatia",
      "Cuba",
      "Cyprus",
      "Czech Republic",
      "Denmark",
      "Djibouti",
      "Dominica",
      "Dominican Republic",
      "Ecuador",
      "Egypt",
      "El Salvador",
      "Equatorial Guinea",
      "Eritrea",
      "Estonia",
      "Eswatini",
      "Ethiopia",
      "Fiji",
      "Finland",
      "France",
      "Gabon",
      "Gambia",
      "Georgia",
      "Germany",
      "Ghana",
      "Greece",
      "Grenada",
      "Guatemala",
      "Guinea",
      "Guinea-Bissau",
      "Guyana",
      "Haiti",
      "Honduras",
      "Hungary",
      "Iceland",
      "India",
      "Indonesia",
      "Iran",
      "Iraq",
      "Ireland",
      "Israel",
      "Italy",
      "Ivory Coast",
      "Jamaica",
      "Japan",
      "Jordan",
      "Kazakhstan",
      "Kenya",
      "Kiribati",
      "Kuwait",
      "Kyrgyzstan",
      "Laos",
      "Latvia",
      "Lebanon",
      "Lesotho",
      "Liberia",
      "Libya",
      "Liechtenstein",
      "Lithuania",
      "Luxembourg",
      "Madagascar",
      "Malawi",
      "Malaysia",
      "Maldives",
      "Mali",
      "Malta",
      "Marshall Islands",
      "Mauritania",
      "Mauritius",
      "Mexico",
      "Micronesia",
      "Moldova",
      "Monaco",
      "Mongolia",
      "Montenegro",
      "Morocco",
      "Mozambique",
      "Myanmar (Burma)",
      "Namibia",
      "Nauru",
      "Nepal",
      "Netherlands",
      "New Zealand",
      "Nicaragua",
      "Niger",
      "Nigeria",
      "North Korea",
      "North Macedonia",
      "Norway",
      "Oman",
      "Pakistan",
      "Palau",
      "Palestine",
      "Panama",
      "Papua New Guinea",
      "Paraguay",
      "Peru",
      "Philippines",
      "Poland",
      "Portugal",
      "Qatar",
      "Romania",
      "Russia",
      "Rwanda",
      "Saint Kitts and Nevis",
      "Saint Lucia",
      "Saint Vincent and the Grenadines",
      "Samoa",
      "San Marino",
      "Sao Tome and Principe",
      "Saudi Arabia",
      "Senegal",
      "Serbia",
      "Seychelles",
      "Sierra Leone",
      "Singapore",
      "Slovakia",
      "Slovenia",
      "Solomon Islands",
      "Somalia",
      "South Africa",
      "South Korea",
      "South Sudan",
      "Spain",
      "Sri Lanka",
      "Sudan",
      "Suriname",
      "Sweden",
      "Switzerland",
      "Syria",
      "Taiwan",
      "Tajikistan",
      "Tanzania",
      "Thailand",
      "Timor-Leste",
      "Togo",
      "Tonga",
      "Trinidad and Tobago",
      "Tunisia",
      "Turkey",
      "Turkmenistan",
      "Tuvalu",
      "Uganda",
      "Ukraine",
      "United Arab Emirates",
      "United Kingdom",
      "United States",
      "Uruguay",
      "Uzbekistan",
      "Vanuatu",
      "Vatican City",
      "Venezuela",
      "Vietnam",
      "Yemen",
      "Zambia",
      "Zimbabwe"
    ];

    return Scaffold(
      backgroundColor:
          dark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        navController.updateIndex(3);
                        Get.back();
                      },
                      child: Icon(CupertinoIcons.arrow_left,
                          color:
                              dark ? AppColors.primaryDark : AppColors.primary),
                    ),
                    Text(
                      'My Profile',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleLarge
                          ?.copyWith(
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      width: 30.w,
                    )
                  ]),
            ),
            SizedBox(height: 10.h),
            Expanded(
                child: Form(
                    key: _formKey,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 30.h),
                      child: ListView(
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 100.w,
                                ),
                                child: CircleAvatar(
                                  radius: 70.r,
                                  backgroundImage: selectedImage != null
                                      ? FileImage(selectedImage!)
                                      : (profileNotifier.isNotEmpty && profileNotifier.first.profilePhoto != null
                                          ? FileImage(profileNotifier.first.profilePhoto!)
                                          : null),
                                ),
                              ),
                              Positioned(
                                  top: 95.h,
                                  right: 110.w,
                                  child: Material(
                                    borderRadius: BorderRadius.circular(50.r),
                                    color: Colors.transparent,
                                    child: Ink(
                                      width: 40.w,
                                      height: 40.h,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: dark
                                              ? AppColors.primaryDark
                                              : AppColors.primary),
                                      child: InkWell(
                                        radius: 40.r,
                                        splashColor: dark
                                            ? AppColors.greyDark
                                                .withOpacity(0.5)
                                            : AppColors.greyLight
                                                .withOpacity(0.5),
                                        splashFactory: InkSparkle.splashFactory,
                                        borderRadius:
                                            BorderRadius.circular(50.r),
                                        onTap: () {
                                          _showBottomSheet();
                                        },
                                        child: Center(
                                          child: Icon(
                                            CupertinoIcons.pen,
                                            size: 26,
                                            color: dark
                                                ? AppColors.backgroundDark
                                                : AppColors.backgroundLight,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ))
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Text(
                            'Name',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(height: 55.h, hint: 'Enter Name'),
                          SizedBox(height: 30.h),
                          Text(
                            'Phone number',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            hint: 'Phone number',
                            controller: _phoneNumberController,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: false),
                          ),
                          SizedBox(height: 30.h),
                          Text(
                            'Profession',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            height: 55.h,
                            hint: 'Enter profession',
                          ),
                          SizedBox(height: 30.h),
                          Text(
                            'Email',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            height: 55.h,
                            hint: 'Enter email address',
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 30.h),
                          Text(
                            'Country',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(
                                    color: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 10.h),
                          CustomDropdown(
                            width: double.infinity,
                            items: countryItem,
                          ),
                          SizedBox(height: 30.h),
                          ActionButton(
                            onTap: () {
                              updateProfile();
                            },
                            title: 'Save',
                          )
                        ],
                      ),
                    )))
          ],
        ),
      ),
    );
  }
}
