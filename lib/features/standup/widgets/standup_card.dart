import 'package:flutter/material.dart';

import '../models/standup.dart';

/// Card displaying a single standup entry.
class StandupCard extends StatelessWidget {
  const StandupCard({super.key, required this.standup});

  final Standup standup;

  bool get _hasBlockers {
    final String? blockers = standup.blockers;
    return blockers != null && blockers.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color borderColor = _hasBlockers ? Colors.red : Colors.green;
    final String? blockers = standup.blockers;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: borderColor, width: 4),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  standup.memberName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _StandupSection(
                  label: 'Did Yesterday',
                  value: standup.didYesterday,
                ),
                const SizedBox(height: 12),
                _StandupSection(
                  label: 'Doing Today',
                  value: standup.doingToday,
                ),
                if (_hasBlockers && blockers != null) ...<Widget>[
                  const SizedBox(height: 12),
                  _StandupSection(
                    label: 'Blockers',
                    value: blockers,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StandupSection extends StatelessWidget {
  const _StandupSection({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
