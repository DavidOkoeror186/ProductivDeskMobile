import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/group/group_card.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/tasks/providers/auth_provider.dart';
import 'package:productiv_mobile/provider/member_group_notifier.dart';

import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/constants.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';

class MemberPage extends ConsumerStatefulWidget {
  const MemberPage({super.key});

  @override
  ConsumerState<MemberPage> createState() => _MemberPageState();
}

class _MemberPageState extends ConsumerState<MemberPage> {
  final GroupRepository _repository = GroupRepository();
  bool isListView = true;
  OverlayEntry? previewGroupOverlay;
  TextEditingController? groupCodeController = TextEditingController();
  bool isTextfieldVisible = false;
  DocumentSnapshot<Object?>? foundGroup;


  
  
  String _formatDate(DateTime date) {
    const months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return "${date.day} ${months[date.month]} ${date.year}";
  }

  Future<void> previewGroup() async {
    final code = groupCodeController!.text.trim();

    if (code.isEmpty) return;

    final groupDoc = await _repository.findGroupByCode(code);
    if (groupDoc == null) {
      if (mounted) {
        AppSnackbar.show(context, "Invalid group ID");
      }
      return;
    }

    setState(() {
      foundGroup = groupDoc;
      AppSnackbar.show(context, 'Group Active');
      showGroupWithGroupCode(context);
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(memberGroupNotifierProvider.notifier)
          .loadJoinedGroups(ref.read(authProvider.notifier).uid!);
    });
  }

  void showGroupWithGroupCode(BuildContext context) {
    if (foundGroup != null) {
      final groupId = foundGroup!.id;
      final data = foundGroup!.data() as Map<String, dynamic>;
      final members = List<String>.from(data['members']?? []);
      final isMember = members.contains(ref.read(authProvider.notifier).uid);


      final dark = HelperFunctions.isDarkMode(context);
      previewGroupOverlay = OverlayEntry(
        builder: (context) {
          return Stack(
            children: [
              GestureDetector(
                onTap: _removeOverlay,
                child: AnimatedOpacity(
                  opacity: 0.8,
                  duration: const Duration(seconds: 1),
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.black,
                  ),
                ),
              ),
              Center(
                  child: Container(
                // padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                width: 300.w,
                height: 350.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight),
                child: GroupCard(
                
                  isMember: isMember,
                    onIconTapped: _removeOverlay,
                    preview: true,
                    isPrivate: true,
                    createdAt: _formatDate(data['createdAt'].toDate()),
                    admins: data['admins'],
                    groupIconUrl: data['groupIconUrl'],
                    groupId: groupId,
                    description: data['description'],
                    membersImages: const [noUser, noUser, noUser],
                    groupName: data['groupName'],
                    groupCode: data['groupCode'],
                    membersCount: data['membersCount'],
                    color: Color(data['color'])),
              ))
            ],
          );
        },
      );
      Overlay.of(context, rootOverlay: true).insert(previewGroupOverlay!);
    }
    AppSnackbar.show(context, "Group not found");
  }

  void _removeOverlay() {
    previewGroupOverlay?.remove();
    previewGroupOverlay == null;
  }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final groupNotifier = ref.watch(memberGroupNotifierProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
      child: Column(
        children: [
          SizedBox(height: 10.h),
          isTextfieldVisible
              ? Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  width: double.infinity,
                  height: 150.h,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: dark
                            ? AppColors.black.withValues(alpha: 0.3)
                            : AppColors.greyLight.withValues(alpha: 0.3),
                        blurRadius: 10.r,
                        offset: Offset(0, 4.h),
                      ),
                    ],
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            LucideIcons.hash,
                            color: dark
                                ? AppColors.primaryDark
                                : AppColors.primary,
                          ),
                          SizedBox(
                            width: 200.w,
                            child: TextField(
                              controller: groupCodeController,
                              decoration: InputDecoration(
                                hintText: "Enter Group ID",
                                hintStyle: Theme.of(context)
                                    .primaryTextTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: dark
                                          ? AppColors.greyDark
                                          : AppColors.greyLight,
                                    ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 20.w, vertical: 18.h),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 200.w,
                            child: ActionButton(
                              title: "Preview Group",
                              onTap: () {
                                previewGroup();

                                setState(() {
                                  isTextfieldVisible = !isTextfieldVisible;
                                });
                              },
                              borderRadius: BorderRadius.circular(20.r),
                              color: dark
                                  ? AppColors.primaryDark
                                  : AppColors.primary,
                            ),
                          ),
                          SizedBox(
                            width: 3.w,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isTextfieldVisible = !isTextfieldVisible;
                                });
                              },
                              child: Container(
                                width: double.infinity,
                                height: 55.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  color: dark
                                      ? AppColors.greyDark.withValues(alpha: 0.1)
                                      : AppColors.greyLight.withValues(alpha: 0.1),
                                ),
                                child: Center(
                                  child: Text(
                                    "Cancel",
                                    style: Theme.of(context)
                                        .primaryTextTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: dark
                                              ? AppColors.greyDark
                                              : AppColors.greyLight,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                )
              : ActionButton(
                  title: "Join Group with ID",
                  iconPresent: true,
                  icon: LucideIcons.plus,
                  onTap: () {
                    setState(() {
                      isTextfieldVisible = !isTextfieldVisible;
                    });
                  },
                ),
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: Align(
              alignment: Alignment.centerRight,
              child: Material(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.transparent,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isListView = !isListView;
                    });
                  },
                  child: InkWell(
                    splashColor: dark
                        ? AppColors.greyDark.withValues(alpha: 0.2)
                        : AppColors.greyLight.withValues(alpha: 0.2),
                    splashFactory: InkSparkle.splashFactory,
                    borderRadius: BorderRadius.circular(20.r),
                    child: Icon(
                      isListView
                          ? LucideIcons.layoutGrid
                          : LucideIcons.list,
                      color: dark
                          ? AppColors.backgroundLight
                          : AppColors.backgroundDark,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
              child: groupNotifier.when(
            data: (groups) {
              if (groups.isEmpty) {
                return Center(
                  child: Text(
                    "You're not a member of any groups yet.",
                    style: Theme.of(context).primaryTextTheme.titleMedium,
                  ),
                );
              }
              return isListView
                  ? ListView.builder(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                      itemCount: groups.length,
                      itemBuilder: (context, index) {
                        final group = groups[index];
                        return Column(
                          children: [
                            GroupCard(
                              isPrivate: group.isPrivate,
                              groupId: group.id!,
                              groupName: group.groupName,
                              groupCode: group.groupCode,
                              color: group.color,
                              dateJoined: '',
                              isListView: isListView,
                            ),
                            SizedBox(height: 10.h)
                          ],
                        );
                      })
                  : GridView.builder(
                      padding: EdgeInsets.symmetric(
                          horizontal: 15.w, vertical: 12.h),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.w,
                          mainAxisExtent: 10.h,
                          childAspectRatio: 0.55),
                      itemBuilder: (context, index) {
                        final group = groups[index];
                        return GroupCard(
                          isPrivate: group.isPrivate,
                          groupId: group.id!,
                          groupName: group.groupName,
                          groupCode: group.groupCode,
                          color: group.color,
                          dateJoined: '',
                          isListView: isListView,
                        );
                      });
            },
            error: (err, st) {
              return Center(
                child: Container(
                  height: 250.h,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    color: dark
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 50.sp,
                        color: dark ? AppColors.primaryDark : AppColors.primary,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "An error occurred, $err",
                        style: Theme.of(context).primaryTextTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              );
            },
            loading: () => Center(
              child: SizedBox(
                height: 30.h,
                width: 30.w,
                child: CircularProgressIndicator(
                  padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
                  strokeWidth: 2.w,
                  color: dark ? AppColors.primaryDark : AppColors.primary,
                ),
              ),
            ),
          ))
        ],
      ),
    );
  }
}
