import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class RegisterController extends GetxController {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  bool _isSubmitting = false;

  void register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        'Warning',
        'Semua field wajib diisi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.amber,
        colorText: Colors.white,
      );
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Warning',
        'Konfirmasi password tidak cocok',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.amber,
        colorText: Colors.white,
      );
      return;
    }

    if (_isSubmitting) return;
    _isSubmitting = true;

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': nameController.text,
          'email': emailController.text,
          'password': passwordController.text,
          'password_confirmation': confirmPasswordController.text,
        }),
      );
      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Bersihkan navigation stack agar halaman login menjadi halaman utama
        // dan tidak menampilkan tombol kembali ke register.
        Get.offAllNamed('/login');
        Get.snackbar(
          'Success',
          'Registrasi berhasil, silakan login',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        final errorMessage = _getErrorMessage(responseBody);

        Get.snackbar(
          'Warning',
          errorMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.amber,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Maaf Server Sedang tidur',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isSubmitting = false;
    }
  }

  String _getErrorMessage(dynamic responseBody) {
    if (responseBody is Map<String, dynamic>) {
      final errors = responseBody['errors'];

      if (errors is Map && errors['email'] is List) {
        final emailErrors = errors['email'] as List;
        if (emailErrors.isNotEmpty) {
          final message = emailErrors.first.toString();
          if (message.contains('validation.unique')) {
            return 'Email sudah terdaftar, silakan gunakan email lain';
          }
          return message;
        }
      }

      final message = responseBody['message']?.toString();
      if (message != null && message.contains('validation.unique')) {
        return 'Email sudah terdaftar, silakan gunakan email lain';
      }
      if (message != null && message.isNotEmpty) {
        return 'Gagal register: $message';
      }
    }

    return 'Registrasi gagal, silakan periksa data Anda';
  }

  // Controllers tidak dibuang ketika route ditutup agar TextField tidak
  // mengakses controller yang sudah disposed selama animasi transisi.
}
