import 'package:eala/core/widgets/segmented_control.dart';
import 'package:eala/features/onboarding/presentation/widgets/fading_list.dart';
import 'package:eala/features/onboarding/presentation/widgets/pick_row.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_player.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_rows.dart';
import 'package:eala/features/onboarding/presentation/widgets/section_label.dart';
import 'package:eala/core/network/media_url.dart';
import 'package:eala/features/voice/domain/entities/voice.dart';
import 'package:eala/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// VOICE (a list that scrolls and fades at its foot) with TONE pinned under it: the
/// body of onboarding's Voice screen, shared with the Create Goal step and the goal
/// screen's voice sheet so all three are one design. Must sit where it can take the
/// remaining height (an [Expanded] child).
class VoiceTonePicker extends StatelessWidget {
  const VoiceTonePicker({
    required this.voices,
    required this.voice,
    required this.tones,
    required this.tone,
    required this.onVoice,
    required this.onTone,
    required this.player,
    this.ground = PickGround.list,
    super.key,
  });

  /// The server's voices and tones (`sound_type`).
  final List<PreviewItem> voices;
  final String? voice;
  final List<(int, String)> tones;
  final int? tone;
  final ValueChanged<String> onVoice;
  final ValueChanged<int> onTone;
  final PreviewPlayer player;

  /// What the rows sit on: the screen's list, or a sheet (the goal's voice sheet).
  final PickGround ground;

  /// The chosen tone's place in the list; the first until one is chosen.
  int get _toneIndex {
    final i = tones.indexWhere((t) => t.$1 == tone);
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(strings.reason_ready_voice),
        SizedBox(height: 8.h),
        Expanded(
          child: FadingList(
            label: strings.reason_ready_voice,
            children: [
              for (final v in voices)
                VoiceRow(
                  voice: v,
                  on: voice == v.id,
                  player: player,
                  ground: ground,
                  onPick: (id) {
                    HapticFeedback.lightImpact().ignore();
                    onVoice(id);
                  },
                ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        SectionLabel(strings.reason_ready_tone),
        SizedBox(height: 10.h),
        SegmentedControl(
          value: _toneIndex,
          options: [for (final (_, title) in tones) title],
          label: strings.reason_ready_tone,
          onChanged: (i) => onTone(tones[i].$1),
        ),
      ],
    );
  }
}

/// A server [Voice] as a row of the list: its portrait, name and "Female · American".
PreviewItem previewItemOfVoice(Voice v) => PreviewItem(
  id: '${v.id}',
  name: v.name,
  desc: [?v.gender, ?v.accent].join(' · '),
  image: v.avatar == null ? null : mediaUrl(v.avatar!),
  sample: v.audio == null ? null : mediaUrl(v.audio!),
);
