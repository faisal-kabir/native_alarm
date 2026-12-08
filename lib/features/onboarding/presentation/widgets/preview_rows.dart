import 'package:flutter/services.dart';
import 'package:eala/main.dart';
import 'package:eala/core/widgets/play_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/preview_player.dart';
import 'package:eala/features/onboarding/presentation/widgets/pick_row.dart';
import 'package:eala/features/onboarding/presentation/widgets/play_art.dart';
import 'package:flutter/widgets.dart';

/// One row of a pick list with a sample to hear: a voice or a soundtrack, as
/// the server has it ([image] and [sample] are URLs; no [sample] = nothing to
/// play, as "None").
@immutable
final class PreviewItem {
  const PreviewItem({
    required this.id,
    required this.name,
    required this.desc,
    this.image,
    this.imageFile,
    this.sample,
  });

  final String id;
  final String name;
  final String desc;
  final String? image;

  /// [image] already downloaded by the app (a full path), shown first.
  final String? imageFile;
  final String? sample;
}

/// A row that plays a sample through the shared [PreviewPlayer]: rebuilds
/// as the player moves, and lets its clip go when it leaves.
abstract class _PreviewRow extends StatefulWidget {
  const _PreviewRow({required this.player, super.key});

  final PreviewPlayer player;

  PreviewClip get clip;

  Widget buildRow(BuildContext context, {required bool playing});

  @override
  State<_PreviewRow> createState() => _PreviewRowState();
}

class _PreviewRowState extends State<_PreviewRow> {
  late final PreviewPlayer _player = widget.player;
  late final String _id = widget.clip.id;

  @override
  void dispose() {
    _player.release(_id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.player,
      builder: (context, _) => widget.buildRow(
        context,
        playing: widget.player.isPlaying(widget.clip.id),
      ),
    );
  }
}

/// `VoiceRow`: the voice's portrait, name and "Female · American", ▶ on the
/// right.
class VoiceRow extends _PreviewRow {
  const VoiceRow({
    required this.voice,
    required this.on,
    required this.onPick,
    required super.player,
    this.ground = PickGround.sheet,
    super.key,
  });

  static const sampleLength = Duration(seconds: 12);

  final PickGround ground;

  final PreviewItem voice;
  final bool on;
  final ValueChanged<String> onPick;

  @override
  PreviewClip get clip => PreviewClip(
    id: 'voice:${voice.id}',
    length: sampleLength,
    asset: voice.sample,
  );

  @override
  Widget buildRow(BuildContext context, {required bool playing}) {
    return PickRow(
      role: PickRole.toggle,
      lines: PickLines.inline,
      on: on,
      ground: ground,
      onTap: () => onPick(voice.id),
      lead: PlayArt(asset: voice.image, round: true, playing: playing),
      name: voice.name,
      desc: voice.desc,
      trail: voice.sample == null
          ? null
          : PlayButton(
              label: playing
                  ? appLanguage(context).onboarding_preview_stop(voice.name)
                  : appLanguage(context).onboarding_preview_hear(voice.name),
              playing: playing,
              filled: on,
              progress: player.progress,
              onTap: () {
                HapticFeedback.lightImpact().ignore();
                player.toggle(clip);
              },
            ),
    );
  }
}

/// `TrackRow`: the soundtrack's art, name and one line; "None" has the empty
/// tile and nothing to play.
class TrackRow extends _PreviewRow {
  const TrackRow({
    required this.track,
    required this.on,
    required this.onPick,
    required super.player,
    this.ground = PickGround.sheet,
    super.key,
  });

  static const previewCap = Duration(seconds: 8);

  final PickGround ground;

  final PreviewItem track;
  final bool on;
  final ValueChanged<String> onPick;

  bool get _hasPreview => track.sample != null;

  @override
  PreviewClip get clip => PreviewClip(
    id: 'track:${track.id}',
    length: previewCap,
    asset: track.sample,
  );

  @override
  Widget buildRow(BuildContext context, {required bool playing}) {
    return PickRow(
      role: PickRole.toggle,
      lines: PickLines.inline,
      on: on,
      ground: ground,
      onTap: () => onPick(track.id),
      lead: _hasPreview
          ? PlayArt(asset: track.image, file: track.imageFile, playing: playing)
          : NoTrackTile(on: on),
      name: track.name,
      desc: track.desc,
      check: false,
      trail: _hasPreview
          ? PlayButton(
              label: playing
                  ? appLanguage(context).onboarding_preview_stop(track.name)
                  : appLanguage(context).onboarding_preview_hear(track.name),
              playing: playing,
              filled: on,
              progress: player.progress,
              onTap: () {
                HapticFeedback.lightImpact().ignore();
                player.toggle(clip);
              },
            )
          : null,
    );
  }
}

/// `RingRow`: how the alarm itself sounds: its art, name and one line, ▶ on the
/// right. A tap on the row only chooses; nothing sounds unless play was pressed.
class RingRow extends _PreviewRow {
  const RingRow({
    required this.tone,
    required this.on,
    required this.onPick,
    required super.player,
    super.key,
  });

  static const previewCap = Duration(milliseconds: 4200);

  final PreviewItem tone;
  final bool on;
  final ValueChanged<String> onPick;

  @override
  PreviewClip get clip => PreviewClip(
    id: 'ring:${tone.id}',
    length: previewCap,
    asset: tone.sample,
  );

  @override
  Widget buildRow(BuildContext context, {required bool playing}) {
    return PickRow(
      on: on,
      onTap: () => onPick(tone.id),
      lead: PlayArt(asset: tone.image, file: tone.imageFile, playing: playing),
      name: tone.name,
      desc: tone.desc,
      trail: tone.sample == null
          ? null
          : PlayButton(
              label: playing
                  ? appLanguage(context).onboarding_preview_stop(tone.name)
                  : appLanguage(context).onboarding_preview_hear(tone.name),
              playing: playing,
              filled: on,
              progress: player.progress,
              onTap: () {
                HapticFeedback.selectionClick().ignore();
                player.toggle(clip);
              },
            ),
    );
  }
}
