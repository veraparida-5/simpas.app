import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/dashboard/dashboard_header.dart';
import '../widgets/dashboard/dashboard_highlight.dart';
import '../widgets/dashboard/mobile_activity_dashboard.dart';
import '../widgets/navigation/main_navigation_scaffold.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    return MainNavigationScaffold(
      currentIndex: 0,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => controller.dasboard(),
          color: AppTheme.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 120),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DashboardHeader(username: controller.username.value),
                      const SizedBox(height: 24),
                      DashboardHighlight(
                        availableRooms: controller.ruanganTersedia.value,
                      ),
                      const SizedBox(height: 26),
                      if (controller.isLoading.value)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(40),
                            child: CircularProgressIndicator(
                              color: AppTheme.primary,
                            ),
                          ),
                        )
                      else
                        MobileActivityDashboard(
                          totalUser: controller.totalUser.value,
                          totalRuangan: controller.totalRuangan.value,
                          totalBooking: controller.totalBooking.value,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
