import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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

class SignUpPage2 extends StatelessWidget {
  const SignUpPage2({super.key});

  @override
  Widget build(BuildContext context) {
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
List<String> genderItem = [
  "Male",
  "Female",
  "Rather not say"
];
    final dark = HelperFunctions.isDarkMode(context);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark));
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
                  SizedBox(height: 10.h),
                  Text('Just one more step to complete our setup',
                      style: Theme.of(context).primaryTextTheme.titleMedium,
                      textAlign: TextAlign.center,)
                ])),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Column(
            children: [
              Textformfield(
                  icon: Icon(LucideIcons.mapPin,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Address'),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                   CustomDropdown(
                    items: countryItem,
                    title: 'Country',
                  ),
                  SizedBox(
                    width:40.w,
                  ),
                   CustomDropdown(
                    items: genderItem,
                    title: 'Gender',
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Textformfield(
                  icon: Icon(LucideIcons.phone,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Phone number'),
              SizedBox(height: 20.h),
              Textformfield(
                  icon: Icon(LucideIcons.lock,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Password'),
              SizedBox(height: 20.h),
              Textformfield(
                  icon: Icon(LucideIcons.lock,
                      color: dark ? AppColors.black : AppColors.white),
                  hint: 'Confirm password'),
              SizedBox(height: 20.h),
              ActionButton(
                title: 'Register',
                onTap: () => Get.toNamed(AppRouter.login),
              ),
              SizedBox(height: 20.h),
              Text('- Or Register with -',
                  style: Theme.of(context).primaryTextTheme.titleSmall),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const ThirdPartyButton(asset: google),
                  const SizedBox(height: 10),
                  ThirdPartyButton(asset: dark ? xDark : xLight),
                  const SizedBox(height: 10),
                  const ThirdPartyButton(asset: facebook),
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
          )
        ])),
      ),
    ));
  }
}
