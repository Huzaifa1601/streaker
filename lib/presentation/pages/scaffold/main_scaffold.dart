import 'package:flutter/material.dart';

import '../home/home_page.dart';
import '../rewards/rewards_page.dart';
import '../leaderboard/leaderboard_page.dart';
import '../calendar/calendar_page.dart';
import '../profile/profile_page.dart';
import '../../../core/widgets/main_bottom_nav.dart';

class MainScaffold extends StatefulWidget {
  static const routeName = '/main';

  const MainScaffold({Key? key}) : super(key: key);

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _index = 0;

  final pages = const [
    HomePage(),
    RewardsPage(),
    LeaderboardPage(),
    CalendarPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: MainBottomNav(
        selectedIndex: _index,
        onTap: (i) {
          if (i == _index) return;
          setState(() => _index = i);
        },
      ),
    );
  }
}
