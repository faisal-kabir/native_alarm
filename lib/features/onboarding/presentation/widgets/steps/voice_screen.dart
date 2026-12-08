import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/fading_list.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_player.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/section_label.dart';
import 'package:eala/core/widgets/segmented_control.dart';
import 'package:eala/features/onboarding/presentation/widgets/pick_row.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_rows.dart';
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
    this.progress = 67,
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

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  /// The chosen tone's place in the list; the first until one is chosen.
  int get _toneIndex {
    final i = widget.tones.indexWhere((t) => t.$1 == widget.tone);
    return i < 0 ? 0 : i;
  }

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
      SectionLabel(appLanguage(context).reason_ready_voice),
      SizedBox(height: 8.h),
      Expanded(
        child: FadingList(
          label: appLanguage(context).reason_ready_voice,
          children: [
            for (final v in widget.voices)
              VoiceRow(
                voice: v,
                on: widget.voice == v.id,
                player: widget.player,
                ground: PickGround.list,
                onPick: (id) {
                  HapticFeedback.lightImpact().ignore();
                  widget.onVoice(id);
                },
              ),
          ],
        ),
      ),
      SizedBox(height: 4.h),
      SectionLabel(appLanguage(context).reason_ready_tone),
      SizedBox(height: 10.h),
      SegmentedControl(
        value: _toneIndex,
        options: [for (final (_, title) in widget.tones) title],
        label: appLanguage(context).reason_ready_tone,
        onChanged: (i) => widget.onTone(widget.tones[i].$1),
      ),
      SizedBox(height: 18.h),
      PillButton(
        label: appLanguage(context).common_continue,
        enabled: true,
        onPressed: widget.onNext,
      ),
    ],
  );
}
