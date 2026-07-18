import 'package:uuid/uuid.dart';

const Object _undefined = Object();
/// A daily standup entry submitted by a team member.
///
/// Captures what was done yesterday, what is planned for today,
/// and any optional blockers.
class Standup {
  final String id;
  final String memberName;
  final String didYesterday;
  final String doingToday;
  final String? blockers;
  final DateTime createdAt;

  const Standup({
    required this.id,
    required this.memberName,
    required this.didYesterday,
    required this.doingToday,
    this.blockers,
    required this.createdAt,
  });

  factory Standup.create({
    required String memberName,
    required String didYesterday,
    required String doingToday,
    String? blockers,
  }) {
    return Standup(
      id: const Uuid().v4(),
      memberName: memberName,
      didYesterday: didYesterday,
      doingToday: doingToday,
      blockers: blockers,
      createdAt: DateTime.now(),
    );
  }

  factory Standup.fromJson(Map<String, dynamic> json) {
    return Standup(
      id: json['id'] as String,
      memberName: json['memberName'] as String,
      didYesterday: json['didYesterday'] as String,
      doingToday: json['doingToday'] as String,
      blockers: json['blockers'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'memberName': memberName,
      'didYesterday': didYesterday,
      'doingToday': doingToday,
      'blockers': blockers,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Standup copyWith({
    String? id,
    String? memberName,
    String? didYesterday,
    String? doingToday,
    Object? blockers = _undefined,
    DateTime? createdAt,
  }) {
    return Standup(
      id: id ?? this.id,
      memberName: memberName ?? this.memberName,
      didYesterday: didYesterday ?? this.didYesterday,
      doingToday: doingToday ?? this.doingToday,
      blockers: blockers == _undefined ? this.blockers : blockers as String?,
      createdAt: createdAt ?? this.createdAt,
    );
  }
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Standup &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            memberName == other.memberName &&
            didYesterday == other.didYesterday &&
            doingToday == other.doingToday &&
            blockers == other.blockers &&
            createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      memberName,
      didYesterday,
      doingToday,
      blockers,
      createdAt,
    );
  }

  @override
  String toString() {
    return 'Standup(id: $id, memberName: $memberName, didYesterday: $didYesterday, doingToday: $doingToday, blockers: $blockers, createdAt: $createdAt)';
  }
}
