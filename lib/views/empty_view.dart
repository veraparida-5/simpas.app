import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/neumorphic_widgets.dart';
import '../widgets/navigation/main_navigation_scaffold.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return MainNavigationScaffold(
      currentIndex: 1,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: NeuContainer(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 48),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.layers_outlined,
                    size: 64,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Halaman Kosong',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Konten untuk halaman ini akan segera hadir.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textSecondary),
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
