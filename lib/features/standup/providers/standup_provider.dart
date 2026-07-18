import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/standup.dart';

part 'standup_provider.g.dart';

/// Manages an in-memory list of standup entries.
@riverpod
class StandupList extends _$StandupList {
  @override
  List<Standup> build() => [];

  void addStandup(Standup standup) {
    state = [...state, standup];
  }
}
