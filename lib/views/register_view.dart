import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/register_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/neumorphic_widgets.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: NeuContainer(
                      padding: EdgeInsets.zero,
                      borderRadius: 16,
                      onTap: Get.back,
                      child: const SizedBox(
                        width: 48,
                        height: 48,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Buat Akun Baru',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Daftar dan mulai kelola ruangan Anda',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 30),
                  NeuContainer(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        NeuTextField(
                          controller: controller.nameController,
                          hint: 'Nama lengkap',
                          icon: Icons.person_outline_rounded,
                        ),
                        const SizedBox(height: 16),
                        NeuTextField(
                          controller: controller.emailController,
                          hint: 'Email',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        NeuTextField(
                          controller: controller.passwordController,
                          hint: 'Password',
                          icon: Icons.lock_outline_rounded,
                          obscureText: true,
                        ),
                        const SizedBox(height: 16),
                        NeuTextField(
                          controller: controller.confirmPasswordController,
                          hint: 'Konfirmasi password',
                          icon: Icons.verified_user_outlined,
                          obscureText: true,
                        ),
                        const SizedBox(height: 26),
                        NeuButton(
                          label: 'Daftar',
                          onPressed: controller.register,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: Get.back,
                    child: const Text(
                      'Sudah punya akun? Masuk',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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
