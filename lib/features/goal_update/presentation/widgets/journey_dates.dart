import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';

/// "Dec 4" this year, else "Dec 4, 2025"; [withYear] always adds the year.
String updateDate(DateTime d, {bool withYear = false, DateTime? now}) {
  final year = (now ?? DateTime.now()).year;
  return !withYear && d.year == year
      ? DateFormat.MMMd().format(d)
      : DateFormat.yMMMd().format(d);
}

/// A day's label on the journey: "Today", "Yesterday", or its date.
String dayLabel(AppLocalizations strings, DateTime day) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  if (day == today) return strings.journey_today;
  if (day == DateTime(today.year, today.month, today.day - 1)) {
    return strings.journey_yesterday;
  }
  return updateDate(day, now: now);
}
