// lib/core/widgets/neon_button.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeonButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final double elevation;

  const NeonButton({
    Key? key,
    required this.onPressed,
    required this.child,
    this.elevation = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.neonBlue.withOpacity(0.9),
              AppColors.neonPink.withOpacity(0.9),
            ],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonBlue.withOpacity(0.25),
              blurRadius: elevation,
              spreadRadius: 1,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Center(child: child),
      ),
    );
  }
}
