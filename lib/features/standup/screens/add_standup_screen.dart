import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/standup.dart';
import '../providers/standup_provider.dart';

/// Form screen for submitting a new standup entry.
class AddStandupScreen extends ConsumerStatefulWidget {
  const AddStandupScreen({super.key});

  @override
  ConsumerState<AddStandupScreen> createState() => _AddStandupScreenState();
}

class _AddStandupScreenState extends ConsumerState<AddStandupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _memberNameController = TextEditingController();
  final TextEditingController _didYesterdayController =
      TextEditingController();
  final TextEditingController _doingTodayController = TextEditingController();
  final TextEditingController _blockersController = TextEditingController();

  @override
  void dispose() {
    _memberNameController.dispose();
    _didYesterdayController.dispose();
    _doingTodayController.dispose();
    _blockersController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    final String blockersText = _blockersController.text.trim();
    final Standup standup = Standup.create(
      memberName: _memberNameController.text.trim(),
      didYesterday: _didYesterdayController.text.trim(),
      doingToday: _doingTodayController.text.trim(),
      blockers: blockersText.isEmpty ? null : blockersText,
    );

    ref.read(standupListProvider.notifier).addStandup(standup);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Standup'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            TextFormField(
              controller: _memberNameController,
              decoration: const InputDecoration(
                labelText: 'Member Name',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Member name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _didYesterdayController,
              decoration: const InputDecoration(
                labelText: 'Did Yesterday',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              textInputAction: TextInputAction.next,
              maxLines: 3,
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Did yesterday is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _doingTodayController,
              decoration: const InputDecoration(
                labelText: 'Doing Today',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              textInputAction: TextInputAction.next,
              maxLines: 3,
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Doing today is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _blockersController,
              decoration: const InputDecoration(
                labelText: 'Blockers',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
                hintText: 'Optional',
              ),
              textInputAction: TextInputAction.done,
              maxLines: 3,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
