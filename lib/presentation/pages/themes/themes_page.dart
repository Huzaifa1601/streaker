// lib/presentation/pages/themes/themes_page.dart
import 'package:flutter/material.dart';

class ThemesPage extends StatelessWidget {
  static const routeName = '/themes';
  const ThemesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Simple placeholder for theme customization. You can expand to let users pick accent colors.
    return Scaffold(
      appBar: AppBar(title: const Text('Themes')),
      body: ListView(
        children: [
          ListTile(title: const Text('Neon Dark (default)')),
          ListTile(title: const Text('Light')),
        ],
      ),
    );
  }
}
