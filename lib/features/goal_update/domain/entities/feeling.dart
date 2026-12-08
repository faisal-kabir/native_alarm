import 'package:equatable/equatable.dart';

/// How an update felt (table `feeling`): optional, one of a few, never counted. The
/// list, its words, colours and icons live on the server.
class Feeling extends Equatable {
  final int id;

  /// Stable key (proud, hopeful, ...).
  final String name;

  /// The word shown under the icon.
  final String title;

  /// What it tells the next morning's message.
  final String? meaning;

  /// Paths of the single-colour outline and filled SVG icons on the server (not URLs:
  /// widgets add the base URL, see `mediaUrl`).
  final String? icon;
  final String? iconFilled;

  /// Tint as an ARGB value; null when the server sent none.
  final int? color;

  const Feeling({
    required this.id,
    required this.name,
    required this.title,
    this.meaning,
    this.icon,
    this.iconFilled,
    this.color,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    title,
    meaning,
    icon,
    iconFilled,
    color,
  ];
}
