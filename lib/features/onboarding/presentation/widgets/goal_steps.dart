import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/audio/sample_player.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/speech/dictation_controller.dart';
import '../../../create_reason/presentation/bloc/create_reason_bloc.dart';
import '../../../create_reason/presentation/bloc/create_reason_event.dart';
import '../../../create_reason/presentation/bloc/create_reason_state.dart';
import 'preview_player.dart';
import 'steps/voice_screen.dart';
import 'steps/write_screens.dart';
import 'voice_tone_picker.dart';

/// The goal's Words (what they want) or, with [why], its Reason (why it matters),
/// typed or said, kept in [CreateReasonBloc]. Onboarding and Create Goal both ask
/// with it.
class GoalWriteStep extends StatefulWidget {
  const GoalWriteStep({
    required this.why,
    required this.onBack,
    required this.onNext,
    this.progress,
    super.key,
  });

  final bool why;
  final VoidCallback onBack;
  final VoidCallback onNext;

  /// 0..100; the screen's own when null.
  final double? progress;

  @override
  State<GoalWriteStep> createState() => _GoalWriteStepState();
}

class _GoalWriteStepState extends State<GoalWriteStep> {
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
      builder: (context, state) {
        final progress = widget.progress;
        if (!widget.why) {
          return WordsScreen(
            onBack: widget.onBack,
            onNext: widget.onNext,
            value: state.purpose,
            onChange: (v) => bloc.add(PurposeChangedEvent(v)),
            dictation: _dictation,
            goals: state.goalSuggestions,
            progress: progress ?? WordsScreen.defaultProgress,
          );
        }
        return ReasonScreen(
          onBack: widget.onBack,
          onNext: widget.onNext,
          value: state.matter,
          onChange: (v) => bloc.add(MatterChangedEvent(v)),
          dictation: _dictation,
          whys: state.whySuggestions,
          progress: progress ?? ReasonScreen.defaultProgress,
        );
      },
    );
  }
}

/// The goal's voice and tone, kept in [CreateReasonBloc], with the samples playing
/// on its own [PreviewPlayer]. [cta] names the button ("Continue" when null).
class GoalVoiceStep extends StatefulWidget {
  const GoalVoiceStep({
    required this.onBack,
    required this.onNext,
    this.progress,
    this.cta,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;
  final double? progress;
  final String? cta;

  @override
  State<GoalVoiceStep> createState() => _GoalVoiceStepState();
}

class _GoalVoiceStepState extends State<GoalVoiceStep> {
  late final PreviewPlayer _player = PreviewPlayer(instance<SamplePlayer>());

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CreateReasonBloc>();
    return BlocBuilder<CreateReasonBloc, CreateReasonState>(
      buildWhen: (a, b) =>
          a.voices != b.voices ||
          a.selectedVoiceId != b.selectedVoiceId ||
          a.soundTypes != b.soundTypes ||
          a.selectedSoundId != b.selectedSoundId,
      builder: (context, state) {
        // Like the design, a voice is chosen from the start: the first one.
        final voice = state.selectedVoice?.id;
        return VoiceScreen(
          onBack: widget.onBack,
          onNext: () {
            if (voice == null) return;
            bloc.add(VoiceSelectedEvent(voice));
            widget.onNext();
          },
          voices: [for (final v in state.voices) previewItemOfVoice(v)],
          voice: voice == null ? null : '$voice',
          tones: [for (final s in state.soundTypes) (s.id, s.title)],
          tone: state.selectedSound?.id,
          onVoice: (id) => bloc.add(VoiceSelectedEvent(int.parse(id))),
          onTone: (id) => bloc.add(SoundSelectedEvent(id)),
          player: _player,
          progress: widget.progress ?? VoiceScreen.defaultProgress,
          cta: widget.cta,
        );
      },
    );
  }
}
