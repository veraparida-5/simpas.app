import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../neumorphic/neu_container.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key, required this.username});
  final String username;

  @override
  Widget build(BuildContext context) {
    final displayName = username.isEmpty ? 'Pengguna' : username;
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [AppTheme.primary, AppTheme.secondary],
            ),
          ),
          child: Text(
            displayName[0].toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat datang kembali',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -.4,
                ),
              ),
            ],
          ),
        ),
        const NeuContainer(
          width: 46,
          height: 46,
          padding: EdgeInsets.zero,
          borderRadius: 15,
          child: Icon(
            Icons.notifications_none_rounded,
            size: 22,
            color: AppTheme.primary,
          ),
        ),
      ],
    );
  }
}
