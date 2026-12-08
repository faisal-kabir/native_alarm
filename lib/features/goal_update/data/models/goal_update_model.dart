import '../../domain/entities/goal_update.dart';

/// One entry of a `reason` row's `updates` JSON array (newest first).
GoalUpdate goalUpdateFromJson(Map<String, dynamic> json) => GoalUpdate(
  id: '${json['id']}',
  text: (json['text'] as String?) ?? '',
  feelingId: (json['feeling_id'] as num?)?.toInt(),
  createdAt: DateTime.tryParse('${json['at']}')?.toLocal() ?? DateTime.now(),
);

/// The `updates` column of a server row ([] when it has none).
List<GoalUpdate> goalUpdatesFromJson(Object? json) => [
  if (json is List)
    for (final item in json)
      if (item is Map<String, dynamic>) goalUpdateFromJson(item),
];

Map<String, dynamic> goalUpdateToJson(GoalUpdate u) => {
  'id': u.id,
  'text': u.text,
  'feeling_id': u.feelingId,
  'at': u.createdAt.toUtc().toIso8601String(),
};
