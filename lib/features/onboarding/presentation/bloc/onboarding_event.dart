import 'package:equatable/equatable.dart';

import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../domain/entities/onboarding_answers.dart';

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

/// The onboarding opened: make sure there is a session and bring the soundtracks and
/// alarm sounds (rows and files) to the device.
class OnboardingStartedEvent extends OnboardingEvent {
  const OnboardingStartedEvent();
}

/// "How do your mornings usually go?"
class MorningAnsweredEvent extends OnboardingEvent {
  const MorningAnsweredEvent(this.answer);
  final MorningAnswer answer;

  @override
  List<Object?> get props => [answer];
}

/// What Eala should call them (empty = skipped).
class NameChangedEvent extends OnboardingEvent {
  const NameChangedEvent(this.name);
  final String name;

  @override
  List<Object?> get props => [name];
}

/// A soundtrack row was chosen; null = "None".
class SoundtrackPickedEvent extends OnboardingEvent {
  const SoundtrackPickedEvent(this.soundTrackId);
  final int? soundTrackId;

  @override
  List<Object?> get props => [soundTrackId];
}

/// The schedule cards (the alarm editor's own): a time, a day, another time.
class WakeTimeChangedEvent extends OnboardingEvent {
  const WakeTimeChangedEvent(this.cardId, this.time);
  final String cardId;
  final AlarmTime time;

  @override
  List<Object?> get props => [cardId, time];
}

class WakeDayToggledEvent extends OnboardingEvent {
  const WakeDayToggledEvent(this.cardId, this.day);
  final String cardId;
  final int day;

  @override
  List<Object?> get props => [cardId, day];
}

class WakeCardAddedEvent extends OnboardingEvent {
  const WakeCardAddedEvent();
}

/// Held "When Eala talks, I get up." for two seconds.
class PromisedEvent extends OnboardingEvent {
  const PromisedEvent();
}

/// The first goal is saved (server and device) with these answers.
class ReasonSavedEvent extends OnboardingEvent {
  const ReasonSavedEvent(this.reason, {this.topicId});
  final Reason reason;

  /// The topic chip it was made from (null for their own words).
  final int? topicId;

  @override
  List<Object?> get props => [reason, topicId];
}

/// "Allow": the system's alarm question, then the first alarm is made.
class AlarmAccessRequestedEvent extends OnboardingEvent {
  const AlarmAccessRequestedEvent();
}

/// Make the first alarm again after it failed.
class AlarmRetryEvent extends OnboardingEvent {
  const AlarmRetryEvent();
}

/// "Turn on notifications" ([ask] true) or "Not now".
class NotificationsAnsweredEvent extends OnboardingEvent {
  const NotificationsAnsweredEvent({required this.ask});
  final bool ask;

  @override
  List<Object?> get props => [ask];
}

/// The paywall's plan (design only).
class PlanChosenEvent extends OnboardingEvent {
  const PlanChosenEvent(this.plan);
  final PaywallPlan plan;

  @override
  List<Object?> get props => [plan];
}

/// The exit offer was shown (it shows once).
class OfferSeenEvent extends OnboardingEvent {
  const OfferSeenEvent();
}

/// Done: keep the answers and open the app. [signedInAtStart]: they signed in from
/// the first screen instead of answering.
class OnboardingFinishedEvent extends OnboardingEvent {
  const OnboardingFinishedEvent({this.signedInAtStart = false});
  final bool signedInAtStart;

  @override
  List<Object?> get props => [signedInAtStart];
}
