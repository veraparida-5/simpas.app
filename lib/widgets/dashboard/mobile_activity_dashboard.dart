import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../neumorphic/neu_container.dart';

const _softAccent = Color(0xFFE8E9FF);

class MobileActivityDashboard extends StatelessWidget {
  const MobileActivityDashboard({
    super.key,
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
  });

  final int totalUser;
  final int totalRuangan;
  final int totalBooking;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _MiniStat(
                label: 'Pengguna',
                value: totalUser,
                icon: Icons.person_outline_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MiniStat(
                label: 'Ruangan',
                value: totalRuangan,
                icon: Icons.sensor_door_outlined,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MiniStat(
                label: 'Booking',
                value: totalBooking,
                icon: Icons.event_note_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final int value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return NeuContainer(
      width: double.infinity,
      height: 108,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      borderRadius: 18,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: _softAccent,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 20,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
