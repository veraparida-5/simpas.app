import 'package:flutter/material.dart';

import 'main_bottom_navbar.dart';

class MainNavigationScaffold extends StatelessWidget {
  const MainNavigationScaffold({
    super.key,
    required this.currentIndex,
    required this.body,
  });
  final int currentIndex;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: body,
      bottomNavigationBar: MainBottomNavbar(currentIndex: currentIndex),
    );
  }
}
