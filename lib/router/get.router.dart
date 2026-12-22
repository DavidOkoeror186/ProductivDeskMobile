import 'package:get/get.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/profile/profile.dart';
import 'package:productiv_mobile/features/auth/profile/security.dart';
import 'package:productiv_mobile/features/auth/profile/settings.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup1.dart';
import 'package:productiv_mobile/features/group/add_group.dart';
import 'package:productiv_mobile/features/group/add_members.dart';
import 'package:productiv_mobile/features/home/views/navbar.dart';
import 'package:productiv_mobile/features/notification/notitfication.dart';

/// Named routes. Only screens that exist are declared here; everything else
/// is pushed with `Get.to(() => Screen(...))` because it needs arguments.
class AppRouter {
  static const login = '/login';
  static const signup1 = '/signup1';
  static const navbar = '/navbar';
  static const profilePage = '/profilePage';
  static const settings = '/settings';
  static const security = '/security';
  static const notifications = '/notifications';
  static const addGroup = '/addGroup';
  static const addMembers = '/addMembers';

  static final routes = <GetPage>[
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: signup1, page: () => const SignUpPage1()),
    GetPage(name: navbar, page: () => const Navbar()),
    GetPage(name: profilePage, page: () => const ProfilePage()),
    GetPage(name: settings, page: () => const SettingsPage()),
    GetPage(name: security, page: () => const SecurityPage()),
    GetPage(name: notifications, page: () => const NotificationPage()),
    GetPage(name: addGroup, page: () => const AddGroupPage()),
    GetPage(name: addMembers, page: () => const AddMembersPage()),
  ];
}
