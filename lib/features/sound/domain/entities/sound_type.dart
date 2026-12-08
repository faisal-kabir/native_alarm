import 'package:equatable/equatable.dart';

/// How a reason should sound: "Encouraging", "Calm", ... (table `sound_type`).
class SoundType extends Equatable {
  final int id;
  final String title;

  /// One line about it, e.g. "Positive, warm and uplifting.".
  final String? description;

  /// Path of its single-colour SVG icon on the server (add the base URL to show it).
  final String? icon;

  /// Tint as an ARGB value (`0xFFRRGGBB`); null when the server sent none.
  final int? color;

  /// The example line in this tone, the same for every goal (column `sample`); a
  /// sample, never the user's own message. Null when the server has none yet.
  final String? sample;

  /// The `sound_track` that suits this tone (column `sound_track_id`): the
  /// onboarding's soundtrack step starts on it. Null when the server sets none.
  final int? soundTrackId;

  /// The tone a new goal starts on (column `is_default`).
  final bool isDefault;

  const SoundType({
    required this.id,
    required this.title,
    this.description,
    this.icon,
    this.color,
    this.sample,
    this.soundTrackId,
    this.isDefault = false,
  });

  /// The tone chosen until the user picks one: the server's default, else the first;
  /// null for no tones.
  static SoundType? defaultOf(List<SoundType> tones) {
    for (final t in tones) {
      if (t.isDefault) return t;
    }
    return tones.isEmpty ? null : tones.first;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    icon,
    color,
    sample,
    soundTrackId,
    isDefault,
  ];
}
