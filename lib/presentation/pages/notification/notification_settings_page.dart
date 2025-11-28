// lib/presentation/pages/notification/notification_settings_page.dart
import 'package:flutter/material.dart';
import '../../../core/utils/notification_helper.dart';

class NotificationSettingsPage extends StatefulWidget {
  static const routeName = '/notifications';
  const NotificationSettingsPage({Key? key}) : super(key: key);

  @override
  State<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  TimeOfDay _time = const TimeOfDay(hour: 20, minute: 0);
  bool _enabled = true;

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: _time);
    if (t != null) setState(() => _time = t);
  }

  Future<void> _save() async {
    if (!_enabled) {
      // cancel logic would go here — for brevity not implemented
      return;
    }
    await NotificationHelper.scheduleDailyReminder(
      id: 0,
      title: 'Complete your streaks!',
      body: 'Don\'t lose your streak today — mark your habits as done.',
      time: _time,
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Daily reminder scheduled')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notification Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              value: _enabled,
              onChanged: (v) => setState(() => _enabled = v),
              title: const Text('Enable daily reminder'),
            ),
            ListTile(
              title: const Text('Reminder Time'),
              subtitle: Text('${_time.format(context)}'),
              onTap: _pickTime,
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
