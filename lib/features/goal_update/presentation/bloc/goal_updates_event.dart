import 'package:equatable/equatable.dart';

import '../../domain/entities/goal_update.dart';

abstract class GoalUpdatesEvent extends Equatable {
  const GoalUpdatesEvent();

  @override
  List<Object?> get props => [];
}

/// A screen showing the goal's journey opened: follow the saved updates and feelings,
/// and bring them up to date from the server.
class GoalUpdatesStartedEvent extends GoalUpdatesEvent {
  const GoalUpdatesStartedEvent();
}

class GoalUpdateAddedEvent extends GoalUpdatesEvent {
  final GoalUpdateDraft draft;

  const GoalUpdateAddedEvent(this.draft);

  @override
  List<Object?> get props => [draft];
}

class GoalUpdateEditedEvent extends GoalUpdatesEvent {
  final String id;
  final GoalUpdateDraft draft;

  const GoalUpdateEditedEvent(this.id, this.draft);

  @override
  List<Object?> get props => [id, draft];
}

class GoalUpdateDeletedEvent extends GoalUpdatesEvent {
  final String id;

  const GoalUpdateDeletedEvent(this.id);

  @override
  List<Object?> get props => [id];
}
