import 'package:flutter/material.dart';

class MainBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const MainBottomNav({
    Key? key,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 4, offset: Offset(0, -2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navIcon(0, 'assets/icons/home.png'),
          _navIcon(1, 'assets/icons/treasure.png'),
          _navIcon(2, 'assets/icons/leaderboard.png'),
          _navIcon(3, 'assets/icons/calendar.png'),
          _navIcon(4, 'assets/icons/profile.png'),
        ],
      ),
    );
  }

  Widget _navIcon(int index, String assetPath) {
    final bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: isSelected
            ? BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(50),
              )
            : null,
        child: Image.asset(
          assetPath,
          height: 38,
          width: 38,
        ),
      ),
    );
  }
}
