import 'goal_update.dart';

/// One day on a goal's journey: its updates (newest first).
class JourneyDay {
  /// The day (midnight, local).
  final DateTime day;
  final List<GoalUpdate> items;

  const JourneyDay(this.day, this.items);
}

/// [updates] (newest first) cut where the day changes.
List<JourneyDay> groupByDay(List<GoalUpdate> updates) {
  final out = <JourneyDay>[];
  for (final u in updates) {
    final d = DateTime(u.createdAt.year, u.createdAt.month, u.createdAt.day);
    if (out.isEmpty || out.last.day != d) out.add(JourneyDay(d, []));
    out.last.items.add(u);
  }
  return out;
}
