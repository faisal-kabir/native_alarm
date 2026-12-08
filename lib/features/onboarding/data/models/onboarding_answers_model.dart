import 'dart:convert';

import '../../../create_alarm/data/models/alarm_server_model.dart';
import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../domain/entities/onboarding_answers.dart';

T? _byName<T extends Enum>(List<T> values, Object? name) {
  for (final v in values) {
    if (v.name == name) return v;
  }
  return null;
}

/// The answers as the device keeps them (the `onboarding` table's JSON).
Map<String, Object?> onboardingAnswersToJson(OnboardingAnswers a) => {
  'mirror': a.mirror?.name,
  'signed_in_at_start': a.signedInAtStart,
  'name': a.name,
  'topic': a.topic,
  'topic_id': a.topicId,
  'purpose': a.purpose,
  'why': a.why,
  'voice_id': a.voiceId,
  'sound_type_id': a.soundTypeId,
  'length': a.lengthSeconds,
  'sound_track_id': a.soundTrackId,
  'wake_minutes': a.wake?.minutesOfDay,
  'days': a.days,
  'promised': a.promised,
  'alarm_access': a.alarmAccess?.name,
  'notify_access': a.notifyAccess?.name,
  'plan': a.plan?.name,
  'offer_seen': a.offerSeen,
  'reason_id': a.reasonId,
  'alarm_id': a.alarmId,
  'completed_at': a.completedAt?.toUtc().toIso8601String(),
};

OnboardingAnswers onboardingAnswersFromJson(Map<String, dynamic> j) {
  int? n(String key) => (j[key] as num?)?.toInt();
  final wake = n('wake_minutes');
  return OnboardingAnswers(
    mirror: _byName(MorningAnswer.values, j['mirror']),
    signedInAtStart: j['signed_in_at_start'] == true,
    name: j['name'] as String? ?? '',
    topic: j['topic'] as String? ?? '',
    topicId: n('topic_id'),
    purpose: j['purpose'] as String? ?? '',
    why: j['why'] as String? ?? '',
    voiceId: n('voice_id'),
    soundTypeId: n('sound_type_id'),
    lengthSeconds: n('length'),
    soundTrackId: n('sound_track_id'),
    wake: wake == null ? null : AlarmTime.fromMinutes(wake),
    days: [
      for (final d in (j['days'] as List? ?? const [])) (d as num).toInt(),
    ],
    promised: j['promised'] == true,
    alarmAccess: _byName(AccessAnswer.values, j['alarm_access']),
    notifyAccess: _byName(AccessAnswer.values, j['notify_access']),
    plan: _byName(PaywallPlan.values, j['plan']),
    offerSeen: j['offer_seen'] == true,
    reasonId: n('reason_id'),
    alarmId: n('alarm_id'),
    completedAt: DateTime.tryParse('${j['completed_at']}')?.toLocal(),
  );
}

OnboardingAnswers onboardingAnswersFromText(String text) =>
    onboardingAnswersFromJson(jsonDecode(text) as Map<String, dynamic>);

/// The server's `onboarding` row for [userId] (days as alarm rows write them:
/// `["Mon","Tue"]`; empty text → null).
Map<String, Object?> onboardingRow(int userId, OnboardingAnswers a) {
  String? text(String s) => s.trim().isEmpty ? null : s.trim();
  return {
    'user_id': userId,
    'mirror': a.mirror?.name,
    'signed_in_at_start': a.signedInAtStart,
    'name': text(a.name),
    'topic': text(a.topic),
    'topic_id': a.topicId,
    'purpose': text(a.purpose),
    'why': text(a.why),
    'voice_id': a.voiceId,
    'sound_type_id': a.soundTypeId,
    'length': a.lengthSeconds,
    'sound_track_id': a.soundTrackId,
    'wake_minutes': a.wake?.minutesOfDay,
    'week_days': a.wake == null
        ? null
        : jsonEncode([for (final d in a.days) serverDayNames[d]]),
    'promised': a.promised,
    'alarm_access': a.alarmAccess?.name,
    'notify_access': a.notifyAccess?.name,
    'plan': a.plan?.name,
    'offer_seen': a.offerSeen,
    'reason_id': a.reasonId,
    'alarm_id': a.alarmId,
    'completed_at': a.completedAt?.toUtc().toIso8601String(),
    'updated_at': DateTime.now().toUtc().toIso8601String(),
  };
}
