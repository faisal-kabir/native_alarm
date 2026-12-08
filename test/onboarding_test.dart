import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:eala/core/database/app_database.dart';
import 'package:eala/features/alarm/domain/usecases/alarm_access_usecases.dart';
import 'package:eala/features/alarm_audio/domain/entities/alarm_audio.dart';
import 'package:eala/features/alarm_audio/domain/usecases/refresh_alarm_audio_usecase.dart';
import 'package:eala/features/alarm_audio/domain/usecases/watch_alarm_audio_usecase.dart';
import 'package:eala/features/auth/domain/usecases/ensure_signed_in_usecase.dart';
import 'package:eala/features/auth/domain/usecases/update_user_name_usecase.dart';
import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/features/create_alarm/domain/usecases/create_alarm_usecase.dart';
import 'package:eala/features/onboarding/data/datasources/onboarding_data_sources.dart';
import 'package:eala/features/onboarding/data/models/onboarding_answers_model.dart';
import 'package:eala/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:eala/features/onboarding/domain/entities/onboarding_answers.dart';
import 'package:eala/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:eala/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:eala/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:eala/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:eala/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/fake_alarm_repository.dart';

const _answers = OnboardingAnswers(
  mirror: MorningAnswer.snooze,
  name: 'Sam',
  topic: 'Fitness',
  topicId: 3,
  purpose: 'Run my first half marathon',
  why: 'To prove I can finish',
  voiceId: 2,
  soundTypeId: 1,
  lengthSeconds: 30,
  wake: AlarmTime(6, 30),
  days: [1, 2, 3, 4, 5],
  promised: true,
  alarmAccess: AccessAnswer.granted,
  notifyAccess: AccessAnswer.skipped,
  plan: PaywallPlan.annual,
  reasonId: 9,
  alarmId: 12,
);

class _Remote implements OnboardingRemoteDataSource {
  final sent = <OnboardingAnswers>[];
  bool fail = false;

  @override
  Future<void> upload(OnboardingAnswers answers) async {
    if (fail) throw Exception('offline');
    sent.add(answers);
  }
}

/// Someone who says no when asked for alarm access.
class _DecliningScheduler extends FakeAlarmScheduler {
  _DecliningScheduler() : super(access: false);

  @override
  Future<void> requestAccess() async => requests++;
}

class _Notifications implements NotificationPermissionDataSource {
  @override
  Future<bool> request() async => true;
}

void main() {
  group('answers', () {
    test('the device\'s copy reads back the same, "None" included', () {
      final text = jsonEncode(onboardingAnswersToJson(_answers));
      expect(onboardingAnswersFromText(text), _answers);
      expect(_answers.soundTrackId, isNull);
    });

    test('the server row: day names, minutes, empty text as null', () {
      final row = onboardingRow(5, _answers.copyWith(why: '  '));
      expect(row['user_id'], 5);
      expect(row['week_days'], '["Mon","Tue","Wed","Thu","Fri"]');
      expect(row['wake_minutes'], 390);
      expect(row['mirror'], 'snooze');
      expect(row['why'], isNull);
      expect(row['sound_track_id'], isNull);
      expect(row['plan'], 'annual');
    });
  });

  group('the device\'s record', () {
    test('a fresh install has none; finishing keeps it', () async {
      final db = AppDatabase(NativeDatabase.memory());
      final local = OnboardingLocalDataSourceImpl(db);
      final remote = _Remote()..fail = true;
      final repo = OnboardingRepositoryImpl(local, remote, _Notifications());

      expect((await repo.isDone()).getOrElse(() => true), isFalse);
      // Offline: kept on the device, not sent.
      expect((await repo.finish(_answers)).getOrElse(() => true), isFalse);
      expect((await repo.isDone()).getOrElse(() => false), isTrue);
      expect((await local.read())!.uploaded, isFalse);

      // The next open with the server sends it.
      remote.fail = false;
      expect((await repo.uploadPending()).getOrElse(() => false), isTrue);
      expect(remote.sent.single, _answers);
      expect((await local.read())!.uploaded, isTrue);
      await db.close();
    });

    test('an install from before the onboarding counts as finished', () async {
      final dir = await Directory.systemTemp.createTemp('onboarding_test');
      final file = File('${dir.path}/eala.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      // What version 12 looked like: no onboarding table.
      await db.customStatement('DROP TABLE onboarding');
      await db.customStatement('PRAGMA user_version = 12');
      await db.close();

      db = AppDatabase(NativeDatabase(file));
      final saved = await OnboardingLocalDataSourceImpl(db).read();
      expect(saved, isNotNull);
      expect(saved!.uploaded, isTrue);
      await db.close();
      await dir.delete(recursive: true);
    });
  });

  group('OnboardingBloc', () {
    late FakeAlarmRepository alarms;
    late FakeAlarmScheduler scheduler;
    late FakeOnboardingRepository onboarding;
    late FakeUserProfileRepository profiles;

    const ring = AlarmAudio(
      kind: AlarmAudioKind.alarmSound,
      id: 4,
      title: 'Chime',
    );
    const track = AlarmAudio(
      kind: AlarmAudioKind.soundTrack,
      id: 6,
      title: 'First Light',
      audio: 'audio/sound_track/business-music.mp3',
    );

    OnboardingBloc build() {
      final audio = FakeAlarmAudioRepository({
        AlarmAudioKind.alarmSound: [ring],
        AlarmAudioKind.soundTrack: [track],
      });
      return OnboardingBloc(
        EnsureSignedInUseCase(FakeAuthRepository()),
        RefreshAlarmAudioUseCase(audio),
        WatchAlarmAudioUseCase(audio),
        RequestAlarmAccessUseCase(scheduler),
        HasAlarmAccessUseCase(scheduler),
        CreateAlarmUseCase(alarms, FakeRemoteAlarmRepository(), scheduler),
        UpdateUserNameUseCase(profiles),
        RequestNotificationsUseCase(onboarding),
        FinishOnboardingUseCase(onboarding),
      );
    }

    setUp(() {
      alarms = FakeAlarmRepository();
      scheduler = FakeAlarmScheduler();
      onboarding = FakeOnboardingRepository();
      profiles = FakeUserProfileRepository();
    });

    test('starts on 6:30 AM weekdays and loads the soundtracks', () async {
      final bloc = build()..add(const OnboardingStartedEvent());
      await bloc.stream.firstWhere((s) => s.soundtracks.isNotEmpty);
      expect(bloc.state.cards.single.time, const AlarmTime(6, 30));
      expect(bloc.state.cards.single.days, [1, 2, 3, 4, 5]);
      // Nothing picked: the tone's soundtrack, else the first row.
      expect(bloc.state.soundtrackFor(99), track.id);
      expect(bloc.state.soundtrackFor(track.id), track.id);
      await bloc.close();
    });

    test('the first alarm: the goal, the soundtrack, the first ring, '
        'ring again for someone who snoozes', () async {
      final bloc = build()..add(const OnboardingStartedEvent());
      await bloc.stream.firstWhere((s) => s.alarmSounds.isNotEmpty);
      bloc
        ..add(const MorningAnsweredEvent(MorningAnswer.snooze))
        ..add(const SoundtrackPickedEvent(6))
        ..add(ReasonSavedEvent(testReason(id: 9, name: 'Fitness'), topicId: 3))
        ..add(const AlarmAccessRequestedEvent());
      final done = await bloc.stream.firstWhere(
        (s) => s.alarmWork == OnboardingWork.done,
      );

      final alarm = alarms.store.values.single;
      expect(alarm.reasonId, 9);
      expect(alarm.soundTrackId, 6);
      expect(alarm.alarmSoundId, ring.id);
      expect(alarm.ringAgain, 1);
      expect(alarm.repeatWeekdays, [1, 2, 3, 4, 5]);
      expect(done.answers.alarmAccess, AccessAnswer.granted);
      expect(done.answers.reasonId, 9);
      expect(done.answers.topicId, 3);
      expect(done.answers.alarmId, isNotNull);

      // Asking again never makes a second alarm.
      bloc.add(const AlarmRetryEvent());
      await pumpEventQueue();
      expect(bloc.state.alarmWork, OnboardingWork.done);
      expect(alarms.store, hasLength(1));
      await bloc.close();
    });

    test('"None" is no soundtrack; declined alarms are said so', () async {
      scheduler = _DecliningScheduler();
      final bloc = build()
        ..add(const SoundtrackPickedEvent(null))
        ..add(ReasonSavedEvent(testReason(id: 9)))
        ..add(const AlarmAccessRequestedEvent());
      final done = await bloc.stream.firstWhere(
        (s) =>
            s.alarmWork != OnboardingWork.working &&
            s.answers.alarmAccess != null,
      );
      expect(done.answers.alarmAccess, AccessAnswer.denied);
      expect(done.soundtrackFor(6), isNull);
      await bloc.close();
    });

    test('finishing keeps every answer and the name', () async {
      final bloc = build()
        ..add(const NameChangedEvent('  Sam '))
        ..add(const NotificationsAnsweredEvent(ask: false))
        ..add(const OnboardingFinishedEvent());
      await bloc.stream.firstWhere((s) => s.finishWork == OnboardingWork.done);
      expect(profiles.names, ['Sam']);
      expect(onboarding.finished!.name, 'Sam');
      expect(onboarding.finished!.notifyAccess, AccessAnswer.skipped);
      expect(onboarding.finished!.completedAt, isNotNull);
      expect(onboarding.notificationAsks, 0);
      await bloc.close();
    });

    test('signing in from the start finishes it with nothing else', () async {
      final bloc = build()
        ..add(const OnboardingFinishedEvent(signedInAtStart: true));
      await bloc.stream.firstWhere((s) => s.finishWork == OnboardingWork.done);
      expect(onboarding.finished!.signedInAtStart, isTrue);
      expect(profiles.names, isEmpty);
      await bloc.close();
    });
  });

  test('the screens: the main path in order, side screens off it', () {
    expect(OnboardingStep.hook.next, OnboardingStep.mirror);
    expect(OnboardingStep.when.next, OnboardingStep.writing);
    expect(OnboardingStep.paywall.next, OnboardingStep.done);
    expect(OnboardingStep.done.next, isNull);
    expect(OnboardingStep.order, isNot(contains(OnboardingStep.signIn)));
    expect(OnboardingStep.order, isNot(contains(OnboardingStep.offer)));
    expect(OnboardingStep.fromName('nope'), OnboardingStep.hook);
    expect(OnboardingStep.voice.path, '/onboarding/voice');
  });
}
