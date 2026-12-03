import 'package:get/get.dart';

import '../routes/app_routes.dart';

class NavigationController extends GetxController {
  final selectedIndex = 0.obs;

  static const _routes = [Routes.dashboard, Routes.empty, Routes.profile];

  void changePage(int index) {
    if (index == selectedIndex.value) return;
    selectedIndex.value = index;
    Get.offNamed(_routes[index]);
  }
}
