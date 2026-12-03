import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class NeuContainer extends StatelessWidget {
  const NeuContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 24,
    this.color = AppTheme.background,
    this.onTap,
    this.width,
    this.height,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color color;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.white,
            offset: Offset(-7, -7),
            blurRadius: 16,
          ),
          BoxShadow(
            color: Color(0x2A8793A7),
            offset: Offset(7, 7),
            blurRadius: 16,
          ),
        ],
      ),
      child: child,
    );
    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: content,
      ),
    );
  }
}
