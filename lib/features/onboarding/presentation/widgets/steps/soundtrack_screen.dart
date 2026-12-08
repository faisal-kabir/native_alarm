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
import 'package:eala/features/onboarding/presentation/widgets/pick_row.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_rows.dart';
import 'package:flutter/widgets.dart';

/// Act2.jsx `Soundtrack` (11b): what plays behind the message, one already
/// chosen to suit the tone so Continue works at once. ▶ plays an 8-second
/// preview.
class SoundtrackScreen extends StatefulWidget {
  const SoundtrackScreen({
    required this.onBack,
    required this.onNext,
    required this.tracks,
    required this.track,
    required this.onTrack,
    required this.player,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// "None" first, then the server's soundtracks.
  final List<PreviewItem> tracks;
  final String track;
  final ValueChanged<String> onTrack;
  final PreviewPlayer player;

  @override
  State<SoundtrackScreen> createState() => _SoundtrackScreenState();
}

class _SoundtrackScreenState extends State<SoundtrackScreen> {
  @override
  void dispose() {
    widget.player.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OnboardingScreen(
    scrolls: false,
    bloom: const Bloom(tone: BloomTone.dusk),
    children: [
      StepTopBar(
        progress: 0.7,
        onBack: widget.onBack,
        padding: EdgeInsets.zero,
      ),
      StepKicker(appLanguage(context).onboarding_kicker_building, top: 18),
      StepTitle(marked(appLanguage(context).onboarding_soundtrack_title)),
      SizedBox(height: 22.h),
      SectionLabel(appLanguage(context).create_alarm_soundtrack),
      SizedBox(height: 8.h),
      Expanded(
        child: FadingList(
          label: appLanguage(context).create_alarm_soundtrack,
          children: [
            for (final t in widget.tracks)
              TrackRow(
                track: t,
                on: widget.track == t.id,
                player: widget.player,
                ground: PickGround.list,
                onPick: (id) {
                  HapticFeedback.lightImpact().ignore();
                  widget.onTrack(id);
                },
              ),
          ],
        ),
      ),
      SizedBox(height: 10.h),
      PillButton(
        label: appLanguage(context).common_continue,
        enabled: true,
        onPressed: widget.onNext,
      ),
    ],
  );
}
