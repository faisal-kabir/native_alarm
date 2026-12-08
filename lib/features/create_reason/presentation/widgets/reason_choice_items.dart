import '../../../../l10n/app_localizations.dart';

/// A reason's length in words, the same wherever it is shown.

/// "Short" for 30 seconds, "Standard" for 45; "N sec" for any other.
String reasonLengthName(AppLocalizations strings, int seconds) =>
    switch (seconds) {
      30 => strings.create_reason_length_30,
      45 => strings.create_reason_length_45,
      _ => strings.seconds_short(seconds),
    };

/// The one line about a length ("Quick and to the point.").
String reasonLengthNote(AppLocalizations strings, int seconds) =>
    switch (seconds) {
      30 => strings.create_reason_length_30_note,
      45 => strings.create_reason_length_45_note,
      _ => '',
    };
