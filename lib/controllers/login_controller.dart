import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final tempStorage = GetStorage();
  final isLoading = false.obs;

  void login() async {
    if (isLoading.value) return;
    isLoading.value = true;

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan password tidak boleh kosong!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isLoading.value = false;
      return;
    }
    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode == 200) {
        final token = responseBody['access_token']?.toString();

        if (token == null || token.isEmpty) {
          throw const FormatException('Token tidak ditemukan pada respons');
        }

        // Respons login Laravel tidak mengirim objek `user`.
        final email = emailController.text.trim();
        tempStorage.write('token', token);

        final userResponse = await http.get(
          Uri.parse('http://127.0.0.1:8000/api/user'),
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );

        if (userResponse.statusCode == 200) {
          final user = jsonDecode(userResponse.body) as Map<String, dynamic>;
          tempStorage.write(
            'username',
            user['name']?.toString() ?? email.split('@').first,
          );
          tempStorage.write('email', user['email']?.toString() ?? email);
        } else {
          tempStorage.write('username', email.split('@').first);
          tempStorage.write('email', email);
        }

        Get.offAllNamed('/dashboard');
        Get.snackbar(
          'Success',
          responseBody['message'] ?? 'Login berhasil',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Warning',
          'Gagal Login ${responseBody['message']}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.amber,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Login gagal: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
