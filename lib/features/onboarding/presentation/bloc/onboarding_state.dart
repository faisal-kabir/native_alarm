import 'package:equatable/equatable.dart';

import '../../../../core/utils/load_status.dart';
import '../../../alarm_audio/domain/entities/alarm_audio.dart';
import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../domain/entities/onboarding_answers.dart';

export '../../../../core/utils/load_status.dart';

/// Where a piece of work stands (the first alarm, finishing).
enum OnboardingWork { idle, working, done, failed }

/// The onboarding's own answers and work. The goal's answers (topic, goal, why, voice,
/// tone, length) are collected by the Create Goal steps' `CreateReasonBloc`, which
/// saves the Reason; they are copied into [answers] once it is saved.
class OnboardingState extends Equatable {
  const OnboardingState({
    this.answers = const OnboardingAnswers(),
    this.cards = const [],
    this.nextCardId = 1,
    this.soundtracks = const [],
    this.soundtracksStatus = LoadStatus.loading,
    this.alarmSounds = const [],
    this.soundtrackChosen = false,
    this.reason,
    this.alarmWork = OnboardingWork.idle,
    this.finishWork = OnboardingWork.idle,
  });

  final OnboardingAnswers answers;

  /// The wake time as the alarm editor's cards (one 6:30 AM weekdays card to start).
  final List<ScheduleCard> cards;
  final int nextCardId;

  /// The device's copy of `sound_track` and `alarm_sound` (rows + files).
  final List<AlarmAudio> soundtracks;
  final LoadStatus soundtracksStatus;
  final List<AlarmAudio> alarmSounds;

  /// A soundtrack row (or "None") was picked; until then the tone's own is shown.
  final bool soundtrackChosen;

  /// The first goal, once saved.
  final Reason? reason;
  final OnboardingWork alarmWork;
  final OnboardingWork finishWork;

  /// The soundtrack that plays: the picked one, else the tone's ([toneTrackId]), else
  /// the first row; null = "None".
  int? soundtrackFor(int? toneTrackId) {
    if (soundtrackChosen) return answers.soundTrackId;
    bool known(int? id) => soundtracks.any((t) => t.id == id);
    if (known(toneTrackId)) return toneTrackId;
    return soundtracks.isEmpty ? null : soundtracks.first.id;
  }

  /// The soundtrack row with [id], if the device has it.
  AlarmAudio? soundtrack(int? id) {
    for (final t in soundtracks) {
      if (t.id == id) return t;
    }
    return null;
  }

  OnboardingState copyWith({
    OnboardingAnswers? answers,
    List<ScheduleCard>? cards,
    int? nextCardId,
    List<AlarmAudio>? soundtracks,
    LoadStatus? soundtracksStatus,
    List<AlarmAudio>? alarmSounds,
    bool? soundtrackChosen,
    Reason? reason,
    OnboardingWork? alarmWork,
    OnboardingWork? finishWork,
  }) => OnboardingState(
    answers: answers ?? this.answers,
    cards: cards ?? this.cards,
    nextCardId: nextCardId ?? this.nextCardId,
    soundtracks: soundtracks ?? this.soundtracks,
    soundtracksStatus: soundtracksStatus ?? this.soundtracksStatus,
    alarmSounds: alarmSounds ?? this.alarmSounds,
    soundtrackChosen: soundtrackChosen ?? this.soundtrackChosen,
    reason: reason ?? this.reason,
    alarmWork: alarmWork ?? this.alarmWork,
    finishWork: finishWork ?? this.finishWork,
  );

  @override
  List<Object?> get props => [
    answers,
    cards,
    nextCardId,
    soundtracks,
    soundtracksStatus,
    alarmSounds,
    soundtrackChosen,
    reason,
    alarmWork,
    finishWork,
  ];
}
