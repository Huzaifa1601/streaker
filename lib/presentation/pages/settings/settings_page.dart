// lib/presentation/pages/settings/settings_page.dart
import 'package:flutter/material.dart';
import '../notification/notification_settings_page.dart';
import '../themes/themes_page.dart';

class SettingsPage extends StatelessWidget {
  static const routeName = '/settings';
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Notifications'),
            onTap: () => Navigator.of(
              context,
            ).pushNamed(NotificationSettingsPage.routeName),
          ),
          ListTile(
            leading: const Icon(Icons.palette),
            title: const Text('Themes'),
            onTap: () => Navigator.of(context).pushNamed(ThemesPage.routeName),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            subtitle: const Text('Version 1.0.0'),
          ),
        ],
      ),
    );
  }
}
