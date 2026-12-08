import 'package:flutter/material.dart';

import '../../../../core/audio/sample_player.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../main.dart';
import '../../../onboarding/presentation/widgets/onboarding_screen.dart'
    show marked;
import '../../../onboarding/presentation/widgets/pick_row.dart'
    show PickGround;
import '../../../onboarding/presentation/widgets/preview_player.dart';
import '../../../onboarding/presentation/widgets/voice_tone_picker.dart';
import '../../../sound/domain/entities/sound_type.dart';
import '../../../voice/domain/entities/voice.dart';

/// A goal's voice and tone chosen together.
typedef VoiceTone = ({int voiceId, int soundTypeId});

/// "Who's waking you up?": the Tone and Voice rows' one sheet, the same list and tone
/// control as Create Goal's last step (samples play; they stop when the sheet goes
/// away). Returns the pair once it is a change, else null. Nothing is saved here: the
/// goal screen holds it behind its Save bar.
Future<VoiceTone?> showVoiceToneSheet(
  BuildContext context, {
  required List<Voice> voices,
  required List<SoundType> tones,
  required int voiceId,
  required int soundTypeId,
}) => showAppSheet<VoiceTone>(
  context,
  builder: (_) => _VoiceToneSheet(
    voices: voices,
    tones: tones,
    voiceId: voiceId,
    soundTypeId: soundTypeId,
  ),
);

class _VoiceToneSheet extends StatefulWidget {
  const _VoiceToneSheet({
    required this.voices,
    required this.tones,
    required this.voiceId,
    required this.soundTypeId,
  });

  final List<Voice> voices;
  final List<SoundType> tones;
  final int voiceId;
  final int soundTypeId;

  @override
  State<_VoiceToneSheet> createState() => _VoiceToneSheetState();
}

class _VoiceToneSheetState extends State<_VoiceToneSheet> {
  late final PreviewPlayer _player = PreviewPlayer(instance<SamplePlayer>());
  late int _voice = widget.voiceId;
  late int _tone = widget.soundTypeId;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final changed = _voice != widget.voiceId || _tone != widget.soundTypeId;
    return AppSheet(
      title: marked(strings.onboarding_voice_title).join(),
      footer: PillButton(
        enabled: changed,
        label: changed ? strings.sheet_use_this : strings.sheet_no_changes,
        onPressed: () =>
            AppSheetScope.of(context)
                .close((voiceId: _voice, soundTypeId: _tone)),
      ),
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.5,
        child: VoiceTonePicker(
          voices: [for (final v in widget.voices) previewItemOfVoice(v)],
          voice: '$_voice',
          tones: [for (final s in widget.tones) (s.id, s.title)],
          tone: _tone,
          onVoice: (id) => setState(() => _voice = int.parse(id)),
          onTone: (id) => setState(() => _tone = id),
          player: _player,
          ground: PickGround.sheet,
        ),
      ),
    );
  }
}
