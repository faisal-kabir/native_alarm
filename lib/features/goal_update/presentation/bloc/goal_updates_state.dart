import 'package:equatable/equatable.dart';

import '../../domain/entities/feeling.dart';
import '../../domain/entities/goal_update.dart';

class GoalUpdatesState extends Equatable {
  /// The goal's updates, newest first.
  final List<GoalUpdate> updates;
  final List<Feeling> feelings;

  /// Whether the first read of the saved updates has arrived.
  final bool loaded;

  /// Counts of failed writes: a screen shows its message when one grows.
  final int saveFailures;
  final int deleteFailures;

  const GoalUpdatesState({
    this.updates = const [],
    this.feelings = const [],
    this.loaded = false,
    this.saveFailures = 0,
    this.deleteFailures = 0,
  });

  /// The feeling with [id] (null for none or one the server dropped).
  Feeling? feeling(int? id) {
    for (final f in feelings) {
      if (f.id == id) return f;
    }
    return null;
  }

  GoalUpdatesState copyWith({
    List<GoalUpdate>? updates,
    List<Feeling>? feelings,
    bool? loaded,
    int? saveFailures,
    int? deleteFailures,
  }) => GoalUpdatesState(
    updates: updates ?? this.updates,
    feelings: feelings ?? this.feelings,
    loaded: loaded ?? this.loaded,
    saveFailures: saveFailures ?? this.saveFailures,
    deleteFailures: deleteFailures ?? this.deleteFailures,
  );

  @override
  List<Object?> get props => [
    updates,
    feelings,
    loaded,
    saveFailures,
    deleteFailures,
  ];
}
