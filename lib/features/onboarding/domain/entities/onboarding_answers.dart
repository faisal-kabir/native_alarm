import 'package:equatable/equatable.dart';

import '../../../create_alarm/domain/entities/alarm_draft.dart';

/// "How do your mornings usually go?" (the onboarding's first question). Saved as its
/// [name] (`onboarding.mirror`).
enum MorningAnswer { snooze, racing, phone, drive }

/// An answer to one of the system's questions (alarms, notifications). [skipped]: the
/// question was never shown ("Not now").
enum AccessAnswer { granted, denied, skipped }

/// The paywall's plans (design only for now: nothing is bought).
enum PaywallPlan { annual, monthly }

/// Everything the onboarding asked, kept on the device until the server has it, and
/// written as one `onboarding` row. Goal answers (topic, purpose, why, voice, tone,
/// length) are the first Reason's; the wake time and days are its alarm's.
class OnboardingAnswers extends Equatable {
  const OnboardingAnswers({
    this.mirror,
    this.signedInAtStart = false,
    this.name = '',
    this.topic = '',
    this.topicId,
    this.purpose = '',
    this.why = '',
    this.voiceId,
    this.soundTypeId,
    this.lengthSeconds,
    this.soundTrackId,
    this.wake,
    this.days = const [],
    this.promised = false,
    this.alarmAccess,
    this.notifyAccess,
    this.plan,
    this.offerSeen = false,
    this.reasonId,
    this.alarmId,
    this.completedAt,
  });

  final MorningAnswer? mirror;

  /// Started with "I already have an account" and signed in (answered nothing else).
  final bool signedInAtStart;

  /// What Eala calls them; empty = "person of mystery".
  final String name;
  final String topic;
  final int? topicId;
  final String purpose;
  final String why;
  final int? voiceId;
  final int? soundTypeId;
  final int? lengthSeconds;

  /// The `sound_track` behind the message; null = "None".
  final int? soundTrackId;

  /// When it rings (the first card's time) and its days (0 = Sun .. 6 = Sat).
  final AlarmTime? wake;
  final List<int> days;

  /// Held "When Eala talks, I get up."
  final bool promised;
  final AccessAnswer? alarmAccess;
  final AccessAnswer? notifyAccess;
  final PaywallPlan? plan;
  final bool offerSeen;

  /// The server ids of the Reason and alarm it made.
  final int? reasonId;
  final int? alarmId;
  final DateTime? completedAt;

  OnboardingAnswers copyWith({
    MorningAnswer? mirror,
    bool? signedInAtStart,
    String? name,
    String? topic,
    int? topicId,
    String? purpose,
    String? why,
    int? voiceId,
    int? soundTypeId,
    int? lengthSeconds,
    int? Function()? soundTrackId,
    AlarmTime? wake,
    List<int>? days,
    bool? promised,
    AccessAnswer? alarmAccess,
    AccessAnswer? notifyAccess,
    PaywallPlan? plan,
    bool? offerSeen,
    int? reasonId,
    int? alarmId,
    DateTime? completedAt,
  }) => OnboardingAnswers(
    mirror: mirror ?? this.mirror,
    signedInAtStart: signedInAtStart ?? this.signedInAtStart,
    name: name ?? this.name,
    topic: topic ?? this.topic,
    topicId: topicId ?? this.topicId,
    purpose: purpose ?? this.purpose,
    why: why ?? this.why,
    voiceId: voiceId ?? this.voiceId,
    soundTypeId: soundTypeId ?? this.soundTypeId,
    lengthSeconds: lengthSeconds ?? this.lengthSeconds,
    soundTrackId: soundTrackId == null ? this.soundTrackId : soundTrackId(),
    wake: wake ?? this.wake,
    days: days ?? this.days,
    promised: promised ?? this.promised,
    alarmAccess: alarmAccess ?? this.alarmAccess,
    notifyAccess: notifyAccess ?? this.notifyAccess,
    plan: plan ?? this.plan,
    offerSeen: offerSeen ?? this.offerSeen,
    reasonId: reasonId ?? this.reasonId,
    alarmId: alarmId ?? this.alarmId,
    completedAt: completedAt ?? this.completedAt,
  );

  @override
  List<Object?> get props => [
    mirror,
    signedInAtStart,
    name,
    topic,
    topicId,
    purpose,
    why,
    voiceId,
    soundTypeId,
    lengthSeconds,
    soundTrackId,
    wake,
    days,
    promised,
    alarmAccess,
    notifyAccess,
    plan,
    offerSeen,
    reasonId,
    alarmId,
    completedAt,
  ];
}
