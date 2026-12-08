/// The rules for a goal's sentence and its why (`src/data/starters.js`).
library;

abstract final class PurposeText {
  /// `PURPOSE_MAX`.
  static const max = 180;

  /// `PURPOSE_MIN`: two real words and a dozen letters.
  static const min = 12;

  /// `WHY_MIN`.
  static const whyMin = 8;

  static final _space = RegExp(r'\s');
  static final _spaces = RegExp(r'\s+');

  /// `clipPurpose`: cut at the last whole word that fits.
  static String clip(String text) {
    if (text.length <= max) return text;
    if (_space.hasMatch(text[max])) return text.substring(0, max).trimRight();
    final cut = text.substring(0, max);
    final space = cut.lastIndexOf(' ');
    return (space > max * 0.6 ? cut.substring(0, space) : cut).trimRight();
  }

  /// `purposeReady`.
  static bool ready(String text) {
    final t = text.trim();
    return t.length >= min && t.split(_spaces).length >= 2;
  }

  /// `whyReady`.
  static bool whyReady(String text) => text.trim().length >= whyMin;
}
