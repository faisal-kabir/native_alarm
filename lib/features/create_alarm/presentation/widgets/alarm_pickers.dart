import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/audio/sample_player.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/network/media_url.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../core/widgets/rise_in.dart';
import '../../../../main.dart';
import '../../../alarm_audio/domain/entities/alarm_audio.dart';
import '../../../onboarding/presentation/widgets/pick_row.dart';
import '../../../onboarding/presentation/widgets/play_art.dart';
import '../../../onboarding/presentation/widgets/preview_player.dart';
import '../../../onboarding/presentation/widgets/preview_rows.dart';
import '../../../reasons/domain/entities/reason.dart';

// The alarm editor's three pickers, the app's sheet rows ([PickRow]: a grey card,
// white when chosen) and one button that commits, off ("No Changes") until the
// choice is a change. Tapping a row only chooses; ▶ only plays.

/// What the Reason picker closed with.
sealed class ReasonPick {
  const ReasonPick();
}

/// A Reason was chosen.
class ReasonPicked extends ReasonPick {
  const ReasonPicked(this.id);

  final int id;
}

/// "New Reason" was tapped (the sheet has closed): open the reason maker.
class ReasonMakeRequested extends ReasonPick {
  const ReasonMakeRequested();
}

/// "What should wake you up?": [pickable] (the chosen one first, then the Reasons no
/// other alarm plays), each led by its voice's portrait, and a last row "New goal".
/// [anyReasons] false: there are none at all yet.
Future<ReasonPick?> showReasonPicker(
  BuildContext context, {
  required List<Reason> pickable,
  required bool anyReasons,
  required int? selectedId,
}) => showAppSheet<ReasonPick>(
  context,
  builder: (_) => _ReasonPicker(
    pickable: pickable,
    anyReasons: anyReasons,
    selectedId: selectedId,
  ),
);

class _ReasonPicker extends StatefulWidget {
  const _ReasonPicker({
    required this.pickable,
    required this.anyReasons,
    required this.selectedId,
  });

  final List<Reason> pickable;
  final bool anyReasons;
  final int? selectedId;

  @override
  State<_ReasonPicker> createState() => _ReasonPickerState();
}

class _ReasonPickerState extends State<_ReasonPicker> {
  late int? _value = widget.selectedId;

  Widget _row(Reason reason) {
    return PickRow(
      lead: PlayArt(
        asset: reason.voice?.avatarUrl,
        round: true,
        playing: false,
      ),
      name: reason.name,
      desc: [
        reason.voice?.name ?? '',
        reason.toneTitle,
      ].where((s) => s.isNotEmpty).join(' · '),
      on: _value == reason.id,
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _value = reason.id);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final value = _value;
    final changed = value != null && value != widget.selectedId;
    final allTaken = widget.anyReasons && widget.pickable.isEmpty;
    return AppSheet(
      title: strings.reason_picker_title,
      subtitle: allTaken
          ? strings.reason_picker_all_taken
          : strings.reason_picker_subtitle,
      footer: widget.pickable.isEmpty
          ? null
          : PillButton(
              enabled: changed,
              label: changed
                  ? strings.reason_picker_select
                  : strings.sheet_no_changes,
              onPressed: () =>
                  AppSheetScope.of(context).close(ReasonPicked(value!)),
            ),
      body: Padding(
        padding: REdgeInsets.only(top: 4, bottom: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            for (final (i, reason) in widget.pickable.indexed)
              RiseIn(
                delay: Duration(milliseconds: i * 40),
                child: _row(reason),
              ),
            if (!widget.anyReasons)
              Padding(
                padding: REdgeInsets.symmetric(vertical: 18),
                child: Text(
                  strings.reason_picker_none,
                  textAlign: TextAlign.center,
                  style: appTheme(context).textTheme.bodyLarge!
                      .copyWith(color: AppColor.textSecondary),
                ),
              ),
            PickRow(
              role: PickRole.button,
              lead: const PickOrb(),
              name: strings.reason_picker_new,
              on: false,
              check: false,
              onTap: () =>
                  AppSheetScope.of(context).close(const ReasonMakeRequested()),
            ),
          ],
        ),
      ),
    );
  }
}

/// A sound sheet: "What plays behind it?" ([soundtrack], from `sound_track`) or
/// "Alarm sound" (from `alarm_sound`), read from the device. ▶ plays the downloaded
/// copy (so it works offline), else the server's. Returns the chosen id, or null when
/// dismissed. It owns its player, so nothing keeps sounding once it has closed.
Future<int?> showSoundSheet(
  BuildContext context, {
  required bool soundtrack,
  required List<AlarmAudio> options,
  required int? selectedId,
}) => showAppSheet<int>(
  context,
  builder: (_) => _SoundSheet(
    soundtrack: soundtrack,
    options: options,
    selectedId: selectedId,
  ),
);

class _SoundSheet extends StatefulWidget {
  const _SoundSheet({
    required this.soundtrack,
    required this.options,
    required this.selectedId,
  });

  final bool soundtrack;
  final List<AlarmAudio> options;
  final int? selectedId;

  @override
  State<_SoundSheet> createState() => _SoundSheetState();
}

class _SoundSheetState extends State<_SoundSheet> {
  late final PreviewPlayer _player = PreviewPlayer(instance<SamplePlayer>());
  late int? _value = widget.selectedId;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Widget _row(AlarmAudio option) {
    final icon = option.icon;
    final audio = option.audio;
    final item = PreviewItem(
      id: '${option.id}',
      name: option.title,
      desc: option.description ?? '',
      image: icon == null || icon.isEmpty ? null : mediaUrl(icon),
      imageFile: option.iconFile,
      sample: audio == null ? null : option.audioFile ?? mediaUrl(audio),
    );
    final on = _value == option.id;
    void pick(String _) {
      HapticFeedback.selectionClick();
      setState(() => _value = option.id);
    }

    return widget.soundtrack
        ? TrackRow(track: item, on: on, onPick: pick, player: _player)
        : RingRow(tone: item, on: on, onPick: pick, player: _player);
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final changed = _value != widget.selectedId;
    return AppSheet(
      title: widget.soundtrack
          ? strings.soundtrack_sheet_title
          : strings.create_alarm_alarm_sound,
      subtitle: widget.soundtrack ? null : strings.alarm_sound_sheet_subtitle,
      footer: PillButton(
        enabled: changed,
        label: changed ? strings.sheet_use_this : strings.sheet_no_changes,
        onPressed: () => AppSheetScope.of(context).close(_value),
      ),
      body: Padding(
        padding: REdgeInsets.only(top: 4, bottom: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [for (final option in widget.options) _row(option)],
        ),
      ),
    );
  }
}
