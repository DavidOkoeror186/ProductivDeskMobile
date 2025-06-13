import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/profile/profile_pic_upload.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup_page_2.dart';
import 'package:productiv_mobile/features/home/views/add_contributors.dart';
import 'package:productiv_mobile/features/home/views/add_task.dart';
import 'package:productiv_mobile/features/home/views/add_todo.dart';
import 'package:productiv_mobile/features/home/views/assigned_task_info.dart';
import 'package:productiv_mobile/features/home/views/edit_task..dart';
import 'package:productiv_mobile/features/home/views/logout.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/splashscreen.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup1.dart';
import 'package:productiv_mobile/features/home/views/profile/profile.dart';
import 'package:productiv_mobile/features/home/views/profile/security.dart';
import 'package:productiv_mobile/features/home/views/profile/settings.dart';
import 'package:productiv_mobile/features/home/views/task_screen.dart';

class AppRouter {
  static const root = '/splash';
  static const login = '/login';
  static const signup1 = '/signup1';
  static const signup2 = '/signup2';
  static const profilePicUpload = '/profilePicUpload';
  static const navbar = '/navbar';
  static const onboarding = '/onboarding';
  static const addTask = '/addTask';
  static const editTask = '/editTask';
  static const taskScreen = '/taskscreen';
  static const addTodo = '/addtodo';
  static const profilePage = '/profilePage';
  static const logout = '/logout';
  static const settings = '/settings';
  static const security = '/security';
  static const assignedTaskInfo = '/assignedTaskInfo';
  static const addContributors = '/addContributors';
  static final routes = <GetPage>[
    GetPage(name: root, page: () => const SplashScreenPage()),
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: signup1, page: () => const SignUpPage1()),
    GetPage(name: signup2, page: () => const SignUpPage2()),
    GetPage(name: profilePicUpload, page: () => const ProfilePicUploadPage()),
    GetPage(name: navbar, page: () => const Navbar()),
    GetPage(name: addTask, page: ()=> const AddTask()),
    GetPage(name: taskScreen, page: ()=> const TaskScreen()),
    GetPage(name: addTodo, page: ()=> const AddTodo()),
    GetPage(name: profilePage, page : ()=> const ProfilePage()),
    GetPage(name: logout, page: ()=> const Logout()),
    GetPage(name: settings, page: ()=> const SettingsPage()),
    GetPage(name: security, page: ()=> const SecurityPage()),
    GetPage(name: assignedTaskInfo, page: ()=> const AssignedTaskInfo()),
    GetPage(name: editTask , page: () => const EditTask()),
    GetPage(name: addContributors, page: ()=> const AddContributorsPage()),
  ];
}
