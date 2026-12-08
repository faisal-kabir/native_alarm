import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_player.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_rows.dart'
    show PreviewItem;
import 'package:eala/features/onboarding/presentation/widgets/voice_tone_picker.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act2.jsx `Voice` (11): VOICE, a list that scrolls and fades at its foot,
/// then TONE pinned above Continue.
class VoiceScreen extends StatefulWidget {
  const VoiceScreen({
    required this.onBack,
    required this.onNext,
    required this.voices,
    required this.voice,
    required this.tones,
    required this.tone,
    required this.onVoice,
    required this.onTone,
    required this.player,
    this.progress = defaultProgress,
    this.cta,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// The server's voices and tones (`sound_type`).
  final List<PreviewItem> voices;
  final String? voice;
  final List<(int, String)> tones;
  final int? tone;
  final ValueChanged<String> onVoice;
  final ValueChanged<int> onTone;
  final PreviewPlayer player;

  final double progress;

  /// Onboarding's place for it, out of 100.
  static const double defaultProgress = 67;

  /// The button's words; "Continue" when null (Create Goal: "Create Goal").
  final String? cta;

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  @override
  void dispose() {
    widget.player.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OnboardingScreen(
    scrolls: false,
    bloom: const Bloom(tone: BloomTone.cool),
    children: [
      StepTopBar(
        progress: widget.progress / 100,
        onBack: widget.onBack,
        padding: EdgeInsets.zero,
      ),
      StepKicker(appLanguage(context).onboarding_kicker_building, top: 18),
      StepTitle(marked(appLanguage(context).onboarding_voice_title)),
      SizedBox(height: 22.h),
      Expanded(
        child: VoiceTonePicker(
          voices: widget.voices,
          voice: widget.voice,
          tones: widget.tones,
          tone: widget.tone,
          onVoice: widget.onVoice,
          onTone: widget.onTone,
          player: widget.player,
        ),
      ),
      SizedBox(height: 18.h),
      PillButton(
        label: widget.cta ?? appLanguage(context).common_continue,
        enabled: true,
        onPressed: widget.onNext,
      ),
    ],
  );
}
