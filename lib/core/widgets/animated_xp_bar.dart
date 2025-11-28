// lib/core/widgets/animated_xp_bar.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AnimatedXpBar extends StatefulWidget {
  final int xp;
  final int level;
  final int xpForNext;

  const AnimatedXpBar({
    Key? key,
    required this.xp,
    required this.level,
    required this.xpForNext,
  }) : super(key: key);

  @override
  State<AnimatedXpBar> createState() => _AnimatedXpBarState();
}

class _AnimatedXpBarState extends State<AnimatedXpBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnim;

  double _getProgress() {
    final prevLevelXP = (widget.level - 1) * widget.xpForNext;
    final curLevelXP = widget.xp - prevLevelXP;
    return (curLevelXP / widget.xpForNext).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _progressAnim = Tween<double>(
      begin: 0,
      end: _getProgress(),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedXpBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    _progressAnim = Tween<double>(
      begin: _progressAnim.value,
      end: _getProgress(),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progressAnim,
      builder: (context, child) {
        return Container(
          height: 18,
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              FractionallySizedBox(
                widthFactor: _progressAnim.value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.neonGreen,
                        AppColors.neonBlue,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              // Centered XP Label
              Align(
                alignment: Alignment.center,
                child: Text(
                  'Level ${widget.level} • '
                  '${(_progressAnim.value * widget.xpForNext).round()} / ${widget.xpForNext} XP',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall // <-- FIXED
                      ?.copyWith(color: AppColors.softWhite),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
