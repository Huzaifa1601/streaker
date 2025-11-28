// lib/presentation/pages/create_streak/create_streak_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/providers.dart';

class CreateStreakPage extends ConsumerStatefulWidget {
  static const routeName = '/create';
  const CreateStreakPage({Key? key}) : super(key: key);

  @override
  ConsumerState<CreateStreakPage> createState() => _CreateStreakPageState();
}

class _CreateStreakPageState extends ConsumerState<CreateStreakPage> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _saving = false;

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    if (title.isEmpty) return;
    setState(() => _saving = true);
    await ref.read(streakViewModelProvider.notifier).create(title, desc);
    setState(() => _saving = false);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Streak')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const CircularProgressIndicator()
                    : const Text('Create'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
