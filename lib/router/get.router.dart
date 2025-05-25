import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/profile/profile_pic_upload.dart';
import 'package:productiv_mobile/features/home/views/add_task.dart';
import 'package:productiv_mobile/features/home/views/add_todo.dart';
import 'package:productiv_mobile/features/home/views/logout.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/splashscreen.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup.dart';
import 'package:productiv_mobile/features/home/views/profile.dart';
import 'package:productiv_mobile/features/home/views/task_screen.dart';

class AppRouter {
  static const root = '/splash';
  static const login = '/login';
  static const signup = '/signup';
  static const profilePicUpload = '/profilePicUpload';
  static const navbar = '/navbar';
  static const onboarding = '/onboarding';
  static const addTask = '/addTask';
  static const taskScreen = '/taskscreen';
  static const addTodo = '/addtodo';
  static const profilePage = '/profilePage';
  static const logout = '/logout';
  static final routes = <GetPage>[
    GetPage(name: root, page: () => const SplashScreenPage()),
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: signup, page: () => const SignUpPage()),
    GetPage(name: profilePicUpload, page: () => const ProfilePicUploadPage()),
    GetPage(name: navbar, page: () => const Navbar()),
    GetPage(name: addTask, page: ()=> const AddTask()),
    GetPage(name: taskScreen, page: ()=> const TaskScreen()),
    GetPage(name: addTodo, page: ()=> const AddTodo()),
    GetPage(name: profilePage, page : ()=> const ProfilePage()),
    GetPage(name: logout, page: ()=> const Logout()),
  ];
}
