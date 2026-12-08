import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/audio/sample_player.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/network/media_url.dart';
import '../../../../core/speech/dictation_controller.dart';
import '../../../../main.dart';
import '../../../alarm_audio/domain/entities/alarm_audio.dart';
import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../../create_reason/presentation/bloc/create_reason_bloc.dart';
import '../../../create_reason/presentation/bloc/create_reason_event.dart';
import '../../../create_reason/presentation/bloc/create_reason_state.dart';
import '../../../settings/presentation/bloc/account_bloc.dart';
import '../../../settings/presentation/bloc/account_event.dart';
import '../../../settings/presentation/bloc/account_state.dart';
import '../../../settings/presentation/widgets/account_notices.dart';
import '../../../voice/domain/entities/voice.dart' as server;
import '../../domain/entities/onboarding_answers.dart';
import '../widgets/steps/hook_screen.dart';
import '../widgets/steps/mirror_screen.dart';
import '../widgets/steps/not_alone_screen.dart';
import '../widgets/steps/sign_in_screen.dart';
import '../widgets/steps/snooze_demo_screen.dart';
import '../widgets/steps/why_not_when_screen.dart';
import '../widgets/steps/year_screen.dart';
import '../widgets/steps/goal_screen.dart';
import '../widgets/steps/name_screen.dart';
import '../widgets/steps/soundtrack_screen.dart';
import '../widgets/steps/voice_screen.dart';
import '../widgets/steps/when_screen.dart';
import '../widgets/steps/write_screens.dart';
import '../widgets/steps/alarm_access_screen.dart';
import '../widgets/steps/done_screen.dart';
import '../widgets/steps/hear_screen.dart';
import '../widgets/steps/notify_screen.dart';
import '../widgets/steps/offer_screen.dart';
import '../widgets/steps/paywall_screen.dart';
import '../widgets/steps/writing_screen.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../../domain/entities/recorded_message.dart';
import '../widgets/message_player.dart';
import '../widgets/preview_player.dart';
import '../widgets/preview_rows.dart';
import '../../domain/entities/onboarding_step.dart';

/// One onboarding screen (the route `/onboarding/<step>`, inside
/// `OnboardingShell`): the design's own screen, fed from the BLoCs.
class OnboardingStepPage extends StatelessWidget {
  const OnboardingStepPage({super.key, required this.step});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    void next() => context.push(step.next!.path);
    // A screen opened with `go` ("Tweak it") has nothing under it: back
    // returns to the message.
    void back() =>
        context.canPop() ? context.pop() : context.go(OnboardingStep.hear.path);
    return switch (step) {
      OnboardingStep.hook => HookScreen(
        onStart: next,
        onSignIn: () => context.push(OnboardingStep.signIn.path),
      ),
      OnboardingStep.signIn => const _SignIn(),
      OnboardingStep.mirror => const _Mirror(),
      OnboardingStep.snooze => SnoozeDemoScreen(onBack: back, onNext: next),
      OnboardingStep.year => YearScreen(onBack: back, onNext: next),
      OnboardingStep.normal => NotAloneScreen(onBack: back, onNext: next),
      OnboardingStep.whyNotWhen => _WhyNotWhen(onBack: back, onNext: next),
      OnboardingStep.firstName => _Name(onBack: back, onNext: next),
      OnboardingStep.topic => _Goal(onBack: back, onNext: next),
      OnboardingStep.purpose ||
      OnboardingStep.matter => _Write(step: step, onBack: back, onNext: next),
      OnboardingStep.voice => _Voice(onBack: back, onNext: next),
      OnboardingStep.soundtrack => _Soundtrack(onBack: back, onNext: next),
      OnboardingStep.when => _When(onBack: back),
      OnboardingStep.writing => const _Writing(),
      OnboardingStep.hear => _Hear(onNext: next),
      OnboardingStep.alarm => _AlarmAccess(onNext: next),
      OnboardingStep.notify => _Notify(onNext: next),
      OnboardingStep.paywall => const _Paywall(),
      OnboardingStep.offer => _Offer(onBack: back),
      OnboardingStep.done => const _Done(),
    };
  }
}

/// The wake time and days the When screen set (the first schedule card).
AlarmTime _wake(OnboardingState state) =>
    state.cards.isEmpty ? const AlarmTime(6, 30) : state.cards.first.time;

Set<int> _days(OnboardingState state) => state.cards.isEmpty
    ? const {1, 2, 3, 4, 5}
    : state.cards.first.days.toSet();

/// A sample that plays from the device when it is kept there, else the server.
String? _source(AlarmAudio a) =>
    a.audioFile ?? (a.audio == null ? null : mediaUrl(a.audio!));

class _SignIn extends StatelessWidget {
  const _SignIn();

  @override
  Widget build(BuildContext context) => AccountNoticeListener(
    // Signed in, the onboarding is over: their goals and alarms come with the
    // account (linked, never replaced).
    child: BlocListener<AccountBloc, AccountState>(
      listenWhen: (a, b) => !a.signedIn && b.signedIn,
      listener: (context, state) => context.read<OnboardingBloc>().add(
        const OnboardingFinishedEvent(signedInAtStart: true),
      ),
      child: SignInScreen(
        onBack: () => context.pop(),
        onProvider: (provider) => context.read<AccountBloc>().add(
          AccountSignInRequestedEvent(provider),
        ),
        onEmail: (_) {},
        onNew: () => context.pop(),
      ),
    ),
  );
}

class _Mirror extends StatelessWidget {
  const _Mirror();

  @override
  Widget build(BuildContext context) {
    final mirror = context.select<OnboardingBloc, MorningAnswer?>(
      (b) => b.state.answers.mirror,
    );
    return MirrorScreen(
      onBack: () => context.pop(),
      onNext: () => context.push(OnboardingStep.mirror.next!.path),
      value: [?mirror],
      onChange: (picked) {
        if (picked.isNotEmpty) {
          context.read<OnboardingBloc>().add(MorningAnsweredEvent(picked.last));
        }
      },
    );
  }
}

class _WhyNotWhen extends StatelessWidget {
  const _WhyNotWhen({required this.onBack, required this.onNext});

  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final voices = context.select<CreateReasonBloc, List<server.Voice>>(
      (b) => b.state.voices,
    );
    return WhyNotWhenScreen(
      onBack: onBack,
      onNext: onNext,
      goals: strings.onboarding_why_goals.split('|'),
      voices: voices,
    );
  }
}

class _Name extends StatelessWidget {
  const _Name({required this.onBack, required this.onNext});

  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final name = context.select<OnboardingBloc, String>(
      (b) => b.state.answers.name,
    );
    return NameScreen(
      onBack: onBack,
      onNext: onNext,
      value: name,
      onChange: (v) => context.read<OnboardingBloc>().add(NameChangedEvent(v)),
    );
  }
}

class _Goal extends StatelessWidget {
  const _Goal({required this.onBack, required this.onNext});

  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CreateReasonBloc, CreateReasonState>(
        buildWhen: (a, b) =>
            a.topics != b.topics || a.selectedTopicId != b.selectedTopicId,
        builder: (context, state) => GoalScreen(
          onBack: onBack,
          onNext: onNext,
          areas: [for (final t in state.topics) t.label],
          value: state.chip?.label,
          onChange: (label) => context.read<CreateReasonBloc>().add(
            TopicPickedEvent(
              state.topics.firstWhere((t) => t.label == label).id,
            ),
          ),
        ),
      );
}

/// Words (the goal) or Reason (why it matters), typed or said.
class _Write extends StatefulWidget {
  const _Write({
    required this.step,
    required this.onBack,
    required this.onNext,
  });

  final OnboardingStep step;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  State<_Write> createState() => _WriteState();
}

class _WriteState extends State<_Write> {
  late final _dictation = instance<DictationController>();

  @override
  void dispose() {
    _dictation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CreateReasonBloc>();
    return BlocBuilder<CreateReasonBloc, CreateReasonState>(
      buildWhen: (a, b) =>
          a.purpose != b.purpose ||
          a.matter != b.matter ||
          a.selectedTopicId != b.selectedTopicId ||
          a.topics != b.topics ||
          a.generalWhys != b.generalWhys,
      builder: (context, state) => widget.step == OnboardingStep.purpose
          ? WordsScreen(
              onBack: widget.onBack,
              onNext: widget.onNext,
              value: state.purpose,
              onChange: (v) => bloc.add(PurposeChangedEvent(v)),
              dictation: _dictation,
              goals: state.goalSuggestions,
            )
          : ReasonScreen(
              onBack: widget.onBack,
              onNext: widget.onNext,
              value: state.matter,
              onChange: (v) => bloc.add(MatterChangedEvent(v)),
              dictation: _dictation,
              whys: state.whySuggestions,
            ),
    );
  }
}

/// Holds one [PreviewPlayer] for a screen's sample rows.
abstract class _Previewing extends StatefulWidget {
  const _Previewing({required this.onBack, required this.onNext});

  final VoidCallback onBack;
  final VoidCallback onNext;

  Widget buildScreen(BuildContext context, PreviewPlayer player);

  @override
  State<_Previewing> createState() => _PreviewingState();
}

class _PreviewingState extends State<_Previewing> {
  late final PreviewPlayer _player = PreviewPlayer(instance<SamplePlayer>());

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.buildScreen(context, _player);
}

class _Voice extends _Previewing {
  const _Voice({required super.onBack, required super.onNext});

  @override
  Widget buildScreen(BuildContext context, PreviewPlayer player) {
    final bloc = context.read<CreateReasonBloc>();
    return BlocBuilder<CreateReasonBloc, CreateReasonState>(
      buildWhen: (a, b) =>
          a.voices != b.voices ||
          a.selectedVoiceId != b.selectedVoiceId ||
          a.soundTypes != b.soundTypes ||
          a.selectedSoundId != b.selectedSoundId,
      builder: (context, state) {
        // Like the design, a voice is chosen from the start: the first one.
        final voice =
            state.selectedVoiceId ??
            (state.voices.isEmpty ? null : state.voices.first.id);
        return VoiceScreen(
          onBack: onBack,
          onNext: () {
            if (voice == null) return;
            bloc.add(VoiceSelectedEvent(voice));
            onNext();
          },
          voices: [
            for (final v in state.voices)
              PreviewItem(
                id: '${v.id}',
                name: v.name,
                desc: [?v.gender, ?v.accent].join(' · '),
                image: v.avatar == null ? null : mediaUrl(v.avatar!),
                sample: v.audio == null ? null : mediaUrl(v.audio!),
              ),
          ],
          voice: voice == null ? null : '$voice',
          tones: [for (final s in state.soundTypes) (s.id, s.title)],
          tone: state.selectedSound?.id,
          onVoice: (id) => bloc.add(VoiceSelectedEvent(int.parse(id))),
          onTone: (id) => bloc.add(SoundSelectedEvent(id)),
          player: player,
        );
      },
    );
  }
}

class _Soundtrack extends _Previewing {
  const _Soundtrack({required super.onBack, required super.onNext});

  /// The app's own "None" row (never on the server).
  static const String none = 'none';

  @override
  Widget buildScreen(BuildContext context, PreviewPlayer player) {
    final strings = appLanguage(context);
    final bloc = context.read<OnboardingBloc>();
    final toneTrack = context.select<CreateReasonBloc, int?>(
      (b) => b.state.selectedSound?.soundTrackId,
    );
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen: (a, b) =>
          a.soundtracks != b.soundtracks ||
          a.soundtrackChosen != b.soundtrackChosen ||
          a.answers.soundTrackId != b.answers.soundTrackId,
      builder: (context, state) {
        final chosen = state.soundtrackFor(toneTrack);
        return SoundtrackScreen(
          onBack: onBack,
          onNext: () {
            bloc.add(SoundtrackPickedEvent(chosen));
            onNext();
          },
          tracks: [
            PreviewItem(
              id: none,
              name: strings.onboarding_soundtrack_none,
              desc: strings.onboarding_soundtrack_none_note,
            ),
            for (final t in state.soundtracks)
              PreviewItem(
                id: '${t.id}',
                name: t.title,
                desc: t.description ?? '',
                image: t.icon == null ? null : mediaUrl(t.icon!),
                imageFile: t.iconFile,
                sample: _source(t),
              ),
          ],
          track: chosen == null ? none : '$chosen',
          onTrack: (id) => bloc.add(
            SoundtrackPickedEvent(id == none ? null : int.parse(id)),
          ),
          player: player,
        );
      },
    );
  }
}

class _When extends StatelessWidget {
  const _When({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<OnboardingBloc>();
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen: (a, b) => a.cards != b.cards,
      builder: (context, state) {
        final card = state.cards.isEmpty ? null : state.cards.first.id;
        return WhenScreen(
          onBack: onBack,
          // From here on the goal is being made: no way back into the questions.
          onNext: () => context.go(OnboardingStep.writing.path),
          wake: _wake(state),
          days: _days(state),
          onWake: (t) {
            if (card == null) return;
            bloc.add(WakeTimeChangedEvent(card, t));
          },
          onToggleDay: (day) {
            if (card != null) bloc.add(WakeDayToggledEvent(card, day));
          },
        );
      },
    );
  }
}

/// Writing: saves the goal (or, after "Tweak it", updates it) while Eala
/// "writes"; once they have promised and it is saved, their message.
class _Writing extends StatefulWidget {
  const _Writing();

  @override
  State<_Writing> createState() => _WritingState();
}

class _WritingState extends State<_Writing> {
  bool _left = false;

  @override
  void initState() {
    super.initState();
    _save();
  }

  void _save() {
    final onboarding = context.read<OnboardingBloc>().state;
    context.read<CreateReasonBloc>().add(
      CreateReasonSubmittedEvent(
        obstacle: onboarding.answers.mirror == MorningAnswer.snooze
            ? MorningAnswer.snooze.name
            : null,
      ),
    );
  }

  void _maybeLeave() {
    final reason = context.read<CreateReasonBloc>().state;
    final onboarding = context.read<OnboardingBloc>().state;
    if (_left ||
        !onboarding.answers.promised ||
        reason.saveStatus != SaveStatus.saved) {
      return;
    }
    _left = true;
    context.go(OnboardingStep.hear.path);
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<CreateReasonBloc, CreateReasonState>(
        listenWhen: (a, b) => a.saveStatus != b.saveStatus,
        listener: (context, state) {
          switch (state.saveStatus) {
            case SaveStatus.saved:
              context.read<OnboardingBloc>().add(
                ReasonSavedEvent(state.createdReason!, topicId: state.chip?.id),
              );
            case SaveStatus.failed:
              final strings = appLanguage(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(strings.onboarding_save_failed),
                  action: SnackBarAction(
                    label: strings.common_try_again,
                    onPressed: _save,
                  ),
                ),
              );
            case SaveStatus.idle || SaveStatus.saving:
              break;
          }
        },
      ),
      BlocListener<OnboardingBloc, OnboardingState>(
        listenWhen: (a, b) =>
            a.reason != b.reason || a.answers.promised != b.answers.promised,
        listener: (context, state) => _maybeLeave(),
      ),
    ],
    child: Builder(
      builder: (context) {
        final strings = appLanguage(context);
        final reason = context.read<CreateReasonBloc>().state;
        final voice = reason.voices
            .where((v) => v.id == reason.selectedVoiceId)
            .firstOrNull;
        return WritingScreen(
          noted: strings.onboarding_writing_noted(reason.topic),
          kept: strings.onboarding_writing_kept(reason.matter.trim()),
          voice: strings.onboarding_writing_voice(voice?.name ?? ''),
          onNext: () =>
              context.read<OnboardingBloc>().add(const PromisedEvent()),
        );
      },
    ),
  );
}

class _Hear extends StatelessWidget {
  const _Hear({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final onboarding = context.read<OnboardingBloc>().state;
    final reason = context.read<CreateReasonBloc>().state;
    final track = onboarding.soundtrack(onboarding.answers.soundTrackId);
    final why = reason.matter.trim();
    // Two sentences: the goal gets its full stop before the why.
    var goal = reason.purpose.trim();
    if (why.isNotEmpty && !RegExp(r'[.!?]$').hasMatch(goal)) goal = '$goal.';
    return HearScreen(
      wake: _wake(onboarding),
      days: _days(onboarding),
      goal: reason.topic,
      message: RecordedMessage.spoken(
        [goal, if (why.isNotEmpty) why].join(' '),
      ),
      newPlayer: (message) => MessagePlayer(
        duration: message.duration,
        player: instance<SamplePlayer>(),
        bed: track == null ? null : _source(track),
      ),
      onNext: onNext,
      onTweak: () => context.go(OnboardingStep.voice.path),
    );
  }
}

class _AlarmAccess extends StatelessWidget {
  const _AlarmAccess({required this.onNext});

  final VoidCallback onNext;

  /// Asks the system, then makes their first alarm; true once it is allowed.
  Future<bool> _ask(OnboardingBloc bloc) async {
    bloc.add(const AlarmAccessRequestedEvent());
    final state = await bloc.stream.firstWhere(
      (s) =>
          s.answers.alarmAccess != null &&
          s.alarmWork != OnboardingWork.working,
    );
    return state.answers.alarmAccess == AccessAnswer.granted;
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<OnboardingBloc>();
    return AlarmAccessScreen(
      wake: _wake(bloc.state),
      ask: () => _ask(bloc),
      onAllow: () {
        if (bloc.state.alarmWork != OnboardingWork.failed) {
          onNext();
          return;
        }
        final strings = appLanguage(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(strings.onboarding_alarm_failed),
            action: SnackBarAction(
              label: strings.common_try_again,
              onPressed: () => bloc.add(const AlarmRetryEvent()),
            ),
          ),
        );
      },
      onSkip: onNext,
    );
  }
}

class _Notify extends StatelessWidget {
  const _Notify({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<OnboardingBloc>();
    return NotifyScreen(
      ask: () async {
        bloc.add(const NotificationsAnsweredEvent(ask: true));
        final state = await bloc.stream.firstWhere(
          (s) => s.answers.notifyAccess != null,
        );
        return state.answers.notifyAccess == AccessAnswer.granted;
      },
      onAllow: onNext,
      onSkip: () {
        if (bloc.state.answers.notifyAccess == null) {
          bloc.add(const NotificationsAnsweredEvent(ask: false));
        }
        onNext();
      },
    );
  }
}

class _Paywall extends StatelessWidget {
  const _Paywall();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<OnboardingBloc>();
    final reason = context.read<CreateReasonBloc>().state;
    return PaywallScreen(
      wake: _wake(bloc.state),
      voices: reason.voices.length,
      tones: reason.soundTypes.length,
      // Leaving the paywall shows the offer, once.
      onBack: () {
        if (bloc.state.answers.offerSeen) {
          context.pop();
          return;
        }
        bloc.add(const OfferSeenEvent());
        context.push(OnboardingStep.offer.path);
      },
      onSubscribe: (plan) {
        bloc.add(
          PlanChosenEvent(
            plan == PaywallPlan.monthly.name
                ? PaywallPlan.monthly
                : PaywallPlan.annual,
          ),
        );
        context.push(OnboardingStep.done.path);
      },
      onRestore: () {},
    );
  }
}

class _Offer extends StatelessWidget {
  const _Offer({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => OfferScreen(
    onBack: onBack,
    onClaim: () {
      context.read<OnboardingBloc>().add(
        const PlanChosenEvent(PaywallPlan.annual),
      );
      context.push(OnboardingStep.done.path);
    },
  );
}

class _Done extends StatelessWidget {
  const _Done();

  @override
  Widget build(BuildContext context) {
    final onboarding = context.read<OnboardingBloc>();
    void finish() => onboarding.add(const OnboardingFinishedEvent());
    return AccountNoticeListener(
      child: BlocListener<AccountBloc, AccountState>(
        listenWhen: (a, b) => !a.signedIn && b.signedIn,
        listener: (context, state) => finish(),
        child: DoneScreen(
          wake: _wake(onboarding.state),
          name: onboarding.state.answers.name.trim(),
          onProvider: (provider) => context.read<AccountBloc>().add(
            AccountSignInRequestedEvent(provider),
          ),
          onSkip: finish,
        ),
      ),
    );
  }
}
