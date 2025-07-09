import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance {
    return Get.find();
  }

  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  void updatePageController(index) => currentPageIndex.value = index;

  void dotNavigation(index) {
    currentPageIndex.value = index;
    pageController.animateToPage(index,
        duration: const Duration(seconds: 1), curve: Curves.easeInOut);
  }

  void nextPage() {
    if (currentPageIndex.value == 2) {
      Get.to(() => const LoginPage(),
          transition: Transition.rightToLeftWithFade,
          duration: const Duration(milliseconds: 800));
    } else {
      int page = currentPageIndex.value + 1;
      pageController.animateToPage(page,
          duration: const Duration(seconds: 1), curve: Curves.easeInCubic);
    }
  }

  void skipPage() {
    pageController.jumpToPage(2);
    currentPageIndex.value = 2;
  }
}
