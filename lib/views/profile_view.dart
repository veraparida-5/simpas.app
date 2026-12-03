import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/navigation/main_navigation_scaffold.dart';
import '../widgets/neumorphic/neu_container.dart';
import '../widgets/profile/profile_menu_tile.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return MainNavigationScaffold(
      currentIndex: 2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 120),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Profil Saya',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  NeuContainer(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    child: Obx(
                      () => Row(
                        children: [
                          Container(
                            width: 82,
                            height: 82,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [AppTheme.primary, AppTheme.secondary],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              controller.username.value.isEmpty
                                  ? 'U'
                                  : controller.username.value[0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.username.value,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  controller.email.value,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.success.withValues(
                                      alpha: .12,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Akun aktif',
                                    style: TextStyle(
                                      color: AppTheme.success,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Pengaturan akun',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ProfileMenuTile(
                    icon: Icons.person_outline_rounded,
                    label: 'Informasi Akun',
                    onTap: controller.showAccountInfo,
                  ),
                  const SizedBox(height: 16),
                  ProfileMenuTile(
                    icon: Icons.notifications_none_rounded,
                    label: 'Notifikasi',
                    onTap: controller.showNotifications,
                  ),
                  const SizedBox(height: 16),
                  ProfileMenuTile(
                    icon: Icons.help_outline_rounded,
                    label: 'Bantuan',
                    onTap: controller.showHelp,
                  ),
                  const SizedBox(height: 28),
                  ProfileMenuTile(
                    icon: Icons.logout_rounded,
                    label: 'Keluar',
                    onTap: controller.logout,
                    danger: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
