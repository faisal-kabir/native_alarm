import 'package:equatable/equatable.dart';

/// One update on a goal's journey, in the person's own words. Updates live inside
/// their goal: the `updates` JSON column of the server's `reason` row.
class GoalUpdate extends Equatable {
  /// The longest an update can be.
  static const int maxLength = 180;

  /// Made on the device when the update is written; stable for edits and deletes.
  final String id;
  final String text;

  /// The chosen feeling (`feeling.id`), or null for none.
  final int? feelingId;
  final DateTime createdAt;

  const GoalUpdate({
    required this.id,
    required this.text,
    required this.createdAt,
    this.feelingId,
  });

  @override
  List<Object?> get props => [id, text, feelingId, createdAt];
}

/// What the sheet hands back: the words and feeling of a new or edited update.
class GoalUpdateDraft extends Equatable {
  final String text;
  final int? feelingId;

  const GoalUpdateDraft(this.text, this.feelingId);

  @override
  List<Object?> get props => [text, feelingId];
}
