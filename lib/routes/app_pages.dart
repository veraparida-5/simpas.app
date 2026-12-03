import 'package:get/get.dart';

import 'app_routes.dart';
import '../views/login_view.dart';
import '../views/register_view.dart';
import '../views/dashboard_view.dart';
import '../views/empty_view.dart';
import '../views/profile_view.dart';

class AppPages {
  static String get initial => Routes.login;

  static final routes = [
    GetPage(name: Routes.login, page: () => const LoginView()),
    GetPage(name: Routes.register, page: () => const RegisterView()),
    GetPage(name: Routes.dashboard, page: () => const DashboardView()),
    GetPage(name: Routes.empty, page: () => const EmptyView()),
    GetPage(name: Routes.profile, page: () => const ProfileView()),
  ];
}
