import 'package:equatable/equatable.dart';

/// What the ready screen's buttons offer.
enum ReasonReadyFoot {
  /// Opened from a half-made alarm: one button, back to it with the new goal.
  returnToAlarm,

  /// An alarm place is free: "Use with alarm", or "Save for later".
  useOrLater,

  /// Every alarm place is taken: "Done".
  done,
}

class ReasonReadyState extends Equatable {
  final int id;

  /// The reason's name as shown (changes at once on a rename).
  final String name;

  /// Goes up by one every time a rename fails (the name is put back), so the page
  /// can say so.
  final int renameFailures;

  /// The buttons under the card (follows the saved alarms).
  final ReasonReadyFoot foot;

  const ReasonReadyState({
    this.id = 0,
    this.name = '',
    this.renameFailures = 0,
    this.foot = ReasonReadyFoot.useOrLater,
  });

  ReasonReadyState copyWith({
    int? id,
    String? name,
    int? renameFailures,
    ReasonReadyFoot? foot,
  }) => ReasonReadyState(
    id: id ?? this.id,
    name: name ?? this.name,
    renameFailures: renameFailures ?? this.renameFailures,
    foot: foot ?? this.foot,
  );

  @override
  List<Object?> get props => [id, name, renameFailures, foot];
}
