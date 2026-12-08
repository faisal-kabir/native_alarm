import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../alarm/domain/usecases/alarm_access_usecases.dart';
import '../../../alarm_audio/domain/entities/alarm_audio.dart';
import '../../../alarm_audio/domain/usecases/refresh_alarm_audio_usecase.dart';
import '../../../alarm_audio/domain/usecases/watch_alarm_audio_usecase.dart';
import '../../../auth/domain/usecases/ensure_signed_in_usecase.dart';
import '../../../auth/domain/usecases/update_user_name_usecase.dart';
import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../../create_alarm/domain/entities/alarm_schedule.dart';
import '../../../create_alarm/domain/usecases/create_alarm_usecase.dart';
import '../../domain/entities/onboarding_answers.dart';
import '../../domain/usecases/onboarding_usecases.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

/// The onboarding's BLoC: its own answers, the wake time (as the alarm editor's
/// cards), the soundtracks, and the work at the end: the first alarm (after the
/// alarm question) and keeping every answer (device, then server). The first goal is
/// saved by the Create Goal steps' `CreateReasonBloc`; [ReasonSavedEvent] brings it in.
@injectable
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final EnsureSignedInUseCase ensureSignedInUseCase;
  final RefreshAlarmAudioUseCase refreshAlarmAudioUseCase;
  final WatchAlarmAudioUseCase watchAlarmAudioUseCase;
  final RequestAlarmAccessUseCase requestAlarmAccessUseCase;
  final HasAlarmAccessUseCase hasAlarmAccessUseCase;
  final CreateAlarmUseCase createAlarmUseCase;
  final UpdateUserNameUseCase updateUserNameUseCase;
  final RequestNotificationsUseCase requestNotificationsUseCase;
  final FinishOnboardingUseCase finishOnboardingUseCase;

  /// The wake time it starts on: 6:30 AM, Monday to Friday (0 = Sun).
  static final AlarmDraft defaultWake = AlarmDraft(
    time: const AlarmTime(6, 30),
    days: const [1, 2, 3, 4, 5],
  );

  OnboardingBloc(
    this.ensureSignedInUseCase,
    this.refreshAlarmAudioUseCase,
    this.watchAlarmAudioUseCase,
    this.requestAlarmAccessUseCase,
    this.hasAlarmAccessUseCase,
    this.createAlarmUseCase,
    this.updateUserNameUseCase,
    this.requestNotificationsUseCase,
    this.finishOnboardingUseCase,
  ) : super(OnboardingState(cards: groupDays(defaultWake, () => 't0'))) {
    on<OnboardingStartedEvent>(_onStarted);
    on<MorningAnsweredEvent>(
      (e, emit) => emit(
        state.copyWith(answers: state.answers.copyWith(mirror: e.answer)),
      ),
    );
    on<NameChangedEvent>(
      (e, emit) =>
          emit(state.copyWith(answers: state.answers.copyWith(name: e.name))),
    );
    on<SoundtrackPickedEvent>(
      (e, emit) => emit(
        state.copyWith(
          soundtrackChosen: true,
          answers: state.answers.copyWith(soundTrackId: () => e.soundTrackId),
        ),
      ),
    );
    on<WakeTimeChangedEvent>(
      (e, emit) => emit(
        state.copyWith(cards: setCardTime(state.cards, e.cardId, e.time)),
      ),
    );
    on<WakeDayToggledEvent>(
      (e, emit) => emit(
        state.copyWith(cards: toggleCardDay(state.cards, e.cardId, e.day)),
      ),
    );
    on<WakeCardAddedEvent>(
      (e, emit) => emit(
        state.copyWith(
          cards: addCard(state.cards, 't${state.nextCardId}'),
          nextCardId: state.nextCardId + 1,
        ),
      ),
    );
    on<PromisedEvent>(
      (e, emit) =>
          emit(state.copyWith(answers: state.answers.copyWith(promised: true))),
    );
    on<ReasonSavedEvent>(_onReasonSaved);
    on<AlarmAccessRequestedEvent>(_onAlarmAccessRequested);
    on<AlarmRetryEvent>((e, emit) => _createAlarm(emit));
    on<NotificationsAnsweredEvent>(_onNotifications);
    on<PlanChosenEvent>(
      (e, emit) =>
          emit(state.copyWith(answers: state.answers.copyWith(plan: e.plan))),
    );
    on<OfferSeenEvent>(
      (e, emit) => emit(
        state.copyWith(answers: state.answers.copyWith(offerSeen: true)),
      ),
    );
    on<OnboardingFinishedEvent>(_onFinished);
    on<_SoundtracksSettledEvent>(
      (e, emit) => emit(
        state.copyWith(
          soundtracksStatus: state.soundtracks.isEmpty
              ? LoadStatus.failed
              : LoadStatus.loaded,
        ),
      ),
    );
  }

  /// The draft the cards make (the editor's own rules), for the first alarm.
  AlarmDraft get _wakeDraft => fromCards(defaultWake, state.cards);

  /// A session first (the goal and alarm are written to the server, and the lists are
  /// readable only signed in), then the sounds' rows and files; the page follows the
  /// device's copy, so offline it shows what is there.
  Future<void> _onStarted(
    OnboardingStartedEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    Future<void> refresh() async {
      final session = await ensureSignedInUseCase(NoParams());
      if (session.isLeft()) return;
      (await refreshAlarmAudioUseCase(NoParams())).fold(
        (failure) => debugPrint('Onboarding sounds: ${failure.message}'),
        (_) {},
      );
    }

    final refreshing = refresh().whenComplete(() {
      if (!isClosed && state.soundtracksStatus == LoadStatus.loading) {
        add(const _SoundtracksSettledEvent());
      }
    });
    await Future.wait([
      refreshing,
      emit.forEach<Either<Failure, List<AlarmAudio>>>(
        watchAlarmAudioUseCase(AlarmAudioKind.soundTrack),
        onData: (result) => result.fold(
          (_) => state,
          (rows) => state.copyWith(
            soundtracks: rows,
            soundtracksStatus: rows.isEmpty
                ? state.soundtracksStatus
                : LoadStatus.loaded,
          ),
        ),
      ),
      emit.forEach<Either<Failure, List<AlarmAudio>>>(
        watchAlarmAudioUseCase(AlarmAudioKind.alarmSound),
        onData: (result) => result.fold(
          (_) => state,
          (rows) => state.copyWith(alarmSounds: rows),
        ),
      ),
    ]);
  }

  void _onReasonSaved(ReasonSavedEvent event, Emitter<OnboardingState> emit) {
    final r = event.reason;
    final wake = _wakeDraft;
    emit(
      state.copyWith(
        reason: r,
        answers: state.answers.copyWith(
          topic: r.topic,
          topicId: event.topicId,
          purpose: r.purpose,
          why: r.why,
          voiceId: r.voiceId,
          soundTypeId: r.soundTypeId,
          lengthSeconds: r.lengthSeconds,
          reasonId: r.id,
          wake: wake.time,
          days: wake.days,
        ),
      ),
    );
  }

  /// The system's question, then the first alarm (made either way: it is the
  /// person's alarm; without access it waits, like the editor's "won't ring" note).
  Future<void> _onAlarmAccessRequested(
    AlarmAccessRequestedEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.alarmWork == OnboardingWork.working) return;
    emit(state.copyWith(alarmWork: OnboardingWork.working));
    await requestAlarmAccessUseCase(NoParams());
    final allowed = (await hasAlarmAccessUseCase(NoParams()))
        .getOrElse(() => true);
    emit(
      state.copyWith(
        answers: state.answers.copyWith(
          alarmAccess: allowed ? AccessAnswer.granted : AccessAnswer.denied,
        ),
      ),
    );
    await _createAlarm(emit);
  }

  /// Makes the first alarm once (the editor's use case: server first, offline kept on
  /// the device and sent later): the goal, the soundtrack, the first alarm sound (the
  /// editor's default), and "ring again" once for someone who snoozes.
  Future<void> _createAlarm(Emitter<OnboardingState> emit) async {
    final reason = state.reason;
    if (reason == null || state.answers.alarmId != null) {
      emit(state.copyWith(alarmWork: OnboardingWork.done));
      return;
    }
    emit(state.copyWith(alarmWork: OnboardingWork.working));
    final draft = _wakeDraft.copyWith(
      reasonId: reason.id,
      soundTrackId: state.answers.soundTrackId,
      alarmSoundId: state.alarmSounds.isEmpty
          ? null
          : state.alarmSounds.first.id,
      again: state.answers.mirror == MorningAnswer.snooze ? 1 : 0,
    );
    final result = await createAlarmUseCase(
      CreateAlarmParams(draft: draft, title: reason.name, now: DateTime.now()),
    );
    result.fold(
      (failure) {
        debugPrint('Onboarding alarm not made: ${failure.message}');
        emit(state.copyWith(alarmWork: OnboardingWork.failed));
      },
      (alarm) => emit(
        state.copyWith(
          alarmWork: OnboardingWork.done,
          answers: alarm.remoteId == null
              ? state.answers
              : state.answers.copyWith(alarmId: alarm.remoteId),
        ),
      ),
    );
  }

  Future<void> _onNotifications(
    NotificationsAnsweredEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    var answer = AccessAnswer.skipped;
    if (event.ask) {
      final allowed = (await requestNotificationsUseCase(NoParams()))
          .getOrElse(() => false);
      answer = allowed ? AccessAnswer.granted : AccessAnswer.denied;
    }
    emit(state.copyWith(answers: state.answers.copyWith(notifyAccess: answer)));
  }

  /// The name goes to the profile (when given), then every answer is kept. The page
  /// opens the app once [OnboardingWork.done]; the answers are on the device even
  /// when the server has to wait.
  Future<void> _onFinished(
    OnboardingFinishedEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.finishWork == OnboardingWork.working) return;
    emit(state.copyWith(finishWork: OnboardingWork.working));
    final name = state.answers.name.trim();
    if (name.isNotEmpty) {
      (await updateUserNameUseCase(name)).fold(
        (failure) =>
            debugPrint('Onboarding name not saved: ${failure.message}'),
        (_) {},
      );
    }
    final answers = state.answers.copyWith(
      name: name,
      signedInAtStart: event.signedInAtStart,
    );
    final result = await finishOnboardingUseCase(answers);
    emit(
      state.copyWith(
        answers: answers,
        finishWork: result.isRight()
            ? OnboardingWork.done
            : OnboardingWork.failed,
      ),
    );
  }
}

/// The first refresh is over (the list now says loaded, or failed when still empty).
class _SoundtracksSettledEvent extends OnboardingEvent {
  const _SoundtracksSettledEvent();
}
