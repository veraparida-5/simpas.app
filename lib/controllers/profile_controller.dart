import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';

import '../routes/app_routes.dart';

class ProfileController extends GetxController {
  final _storage = GetStorage();
  final username = ''.obs;
  final email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = _storage.read<String>('username') ?? 'Pengguna';
    email.value = _storage.read<String>('email') ?? '-';
  }

  void logout() {
    Get.offAllNamed(Routes.login);
  }

  void showAccountInfo() {
    Get.defaultDialog(
      title: 'Informasi Akun',
      middleText: '${username.value}\n${email.value}',
      textConfirm: 'Tutup',
      confirmTextColor: Colors.white,
      onConfirm: Get.back,
    );
  }

  void showNotifications() => Get.snackbar(
    'Notifikasi',
    'Belum ada notifikasi baru.',
    snackPosition: SnackPosition.BOTTOM,
  );

  void showHelp() => Get.snackbar(
    'Bantuan',
    'Silakan hubungi administrator untuk mendapatkan bantuan.',
    snackPosition: SnackPosition.BOTTOM,
  );
}
