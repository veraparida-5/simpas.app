import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'package:simpas/binding/dashboard.dart';

class DashboardController extends GetxController {
  // Logika state management dashboard dapat ditambahkan di sini
  final tempStorage = GetStorage();
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;
  final isLoading = false.obs;

  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final ruanganTersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();
    token.value = tempStorage.read<String>('token') ?? '';
    username.value = tempStorage.read<String>('username') ?? '';
    email.value = tempStorage.read<String>('email') ?? '';
    dasboard();
  }

  void dasboard() async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      final Map<String, dynamic> responseBody = json.decode(response.body);
      DashboardModel data = DashboardModel.fromJson(responseBody);

      if (response.statusCode == 200) {
        totalUser.value = data.totalUser;
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        ruanganTersedia.value = data.ruanganTersedia;
        isLoading.value = false;
      }
    } catch (e) {
      print(e);
      isLoading.value = false;
    }
  }
}
