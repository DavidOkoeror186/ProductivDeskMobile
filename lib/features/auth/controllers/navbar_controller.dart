import 'package:get/get.dart';

class NavbarController extends GetxController{
  static NavbarController get instance {
    return Get.find();
  }
  final Rx<int> selectedIndex = 0.obs;

  void updateIndex(index){
    selectedIndex.value = index;
  }
}