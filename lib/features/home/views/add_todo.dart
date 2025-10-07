import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/home/views/add_task.dart';
import 'package:productiv_mobile/model/task_model.dart';
import 'package:productiv_mobile/provider/todo_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/utils/helpers.dart';
import 'package:productiv_mobile/widget/custom_button.dart';
import 'package:productiv_mobile/widget/textformfield.dart';
import 'package:uuid/uuid.dart';

class AddTodo extends ConsumerStatefulWidget {
  const AddTodo({super.key});

  @override
  ConsumerState<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends ConsumerState<AddTodo> {
    final uuid = const Uuid();
    final todoNameController = TextEditingController();

    @override
    void dispose(){
      todoNameController.dispose();
      super.dispose();
    }

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const AddTask(),
            Positioned(
                top: 0,
                right: 0,
                left: 0,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.backgroundDark.withOpacity(0.7)),
                  child: Center(
                    child: Container(
                      width: 350.w,
                      height: 350.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: dark
                              ? AppColors.backgroundDark
                              : AppColors.backgroundLight,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 2,
                              spreadRadius: 3,
                              offset: const Offset(0, 5),
                            )
                          ]),
                      child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 40.h),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(height: 20.h),
                                CustomTextField(
                                  controller: todoNameController,
                                    hint: 'Enter Todo...',
                                    borderColor: dark
                                        ? AppColors.primaryDark
                                        : AppColors.primary),
                                SizedBox(height: 40.h),
                                ActionButton(
                                  title: 'Add Todo',
                                  onTap: () {
                                    try{
                                      if(todoNameController.text.isEmpty){
                                        AppSnackbar.show(context, "Please add a title");
                                        return;
                                      }
                                      ref.read(todoNotifierProvider.notifier).addTodo(
                                        TodoModel(id: uuid.v7(), todoName: todoNameController.text.trim())
                                      );
                                      Get.back();
                                    } catch (e){
                                        AppSnackbar.show(context, "Error adding todo : $e");
                                    }
                                    
                                  },
                                ),
                                SizedBox(height: 20.h),
                                ActionButton(
                                    color: dark
                                        ? AppColors.greyDark.withOpacity(0.4)
                                        : AppColors.greyLight.withOpacity(0.4),
                                    title: 'Cancel',
                                    onTap: () {
                                      Get.back();
                                    })
                              ],
                            ),
                          )),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
