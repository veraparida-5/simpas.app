import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../neumorphic/neu_container.dart';

class DashboardHighlight extends StatelessWidget {
  const DashboardHighlight({super.key, required this.availableRooms});
  final int availableRooms;

  @override
  Widget build(BuildContext context) {
    return NeuContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      borderRadius: 24,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RUANGAN TERSEDIA',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$availableRooms',
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 38,
                        height: 1,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.8,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 8, bottom: 3),
                      child: Text(
                        'siap digunakan',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: .10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.meeting_room_outlined,
              color: AppTheme.primary,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }
}
