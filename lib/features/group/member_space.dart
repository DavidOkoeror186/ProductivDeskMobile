
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:productiv_mobile/features/group/group_card.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class MemberPage extends StatefulWidget {
  const MemberPage({super.key});

  @override
  State<MemberPage> createState() => _MemberPageState();
}

class _MemberPageState extends State<MemberPage> {
  bool isListView = true;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: Align(
              alignment: Alignment.centerRight,
              child: Material(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent,
                child: Ink(
                  width: 35.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: Colors.transparent,
                  ),
                  child: InkWell(
                    splashColor: dark
                        ? AppColors.greyDark.withOpacity(0.2)
                        : AppColors.greyLight.withOpacity(0.2),
                    splashFactory: InkSparkle.splashFactory,
                    borderRadius: BorderRadius.circular(20.r),
                    onTap: () {
                      setState(() {
                        isListView = !isListView;
                      });
                    },
                    child: Icon(
                      isListView ? Icons.menu : Iconsax.element_3,
                      color: dark
                          ? AppColors.backgroundLight
                          : AppColors.backgroundDark,
                      size: isListView ? 28.sp : 24.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
              GroupCard(
                  isPrivate: true,
                  groupName: 'Flutter Dev Space',
                  membersImages: const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: false,
                  color: dark ? AppColors.dustyLavenderDark : AppColors.dustyLavenderLight,
                  
                ),
                SizedBox(height: 20.h),
               GroupCard(
                  isPrivate: false,
                  groupName: 'LLBT Dev Team',
                  membersImages: const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: true,
                  color: dark ? AppColors.fadedMauveDark : AppColors.fadedMauveLight,
                
                ),
                SizedBox(height: 20.h),
                GroupCard(
                  isPrivate: true,
                  groupName: 'Wiz STEAM',
                  membersImages: const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: false,
                  color: dark ? AppColors.frostedLeafDark : AppColors.frostedLeafLight,
                  
                ),
                SizedBox(height: 20.h),
               GroupCard(
                  isPrivate: false,
                  groupName: 'Taj Planning Team',
                  membersImages:const  [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: false,
                  color: dark ? AppColors.cocoaMistDark : AppColors.cocoaMistLight,
                  
                ),
                SizedBox(height: 20.h),
                GroupCard(
                  isPrivate: true,
                  groupName: 'ProductivDesk Dev Team',
                  membersImages: const[
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: true, color: dark ? AppColors.paleButterDark : AppColors.paleButterLight,
                  
                ),
                SizedBox(height: 20.h),
                 GroupCard(
                  isPrivate: false,
                  groupName: 'Asphalt Workers',
                  membersImages:const [
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                    noUser,
                  ],
                  dateJoined: 'July 2025',
                  dateCreated: 'August 2021',
                  isAdmin: false,
                  color: dark ? AppColors.creamClayDark : AppColors.creamClayLight,
                  
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
