import 'package:flutter/material.dart';

/// Every colour the app uses. Widgets read colours from here (or from the theme),
/// never as literals. Values come from the design tokens (`tokens.css`, iOS dark).
abstract final class AppColor {
  // Brand
  static const Color primary = Color(0xFFFF9A3C); // --accent-fill, gold/orange
  static const Color onPrimary = Color(0xFF000000);

  // Surfaces
  static const Color backgroundColor = Color(0xFF000000);
  static const Color cardColor = Color(0xFF1C1C1E); // --ios-card
  static const Color surfaceSecondary = Color(0xFF2C2C2E);
  // Empty place in the alarm meter.
  static const Color slotFree = Color(0xFF3A3A3C);

  // Text
  static const Color titleColor = Color(0xFFF7F5F1); // large screen titles
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0x99EBEBF5); // rgba(235,235,245,.6)
  static const Color textMuted = Color(0x4DEBEBF5); // rgba(235,235,245,.3)
  static const Color iconColor = Color(0xFFFFFFFF);

  // Floating tab bar (glass)
  static const Color tabIdle = Color(0xEBFFFFFF); // rgba(255,255,255,.92)
  static const Color dockFadeMid = Color(0x38000000);
  static const Color dockFadeBottom = Color(0x66000000);
  static const Color dockGlass = Color(0x611E1E20); // rgba(30,30,32,.38)
  static const Color dockSheenTop = Color(0x12FFFFFF);
  static const Color dockSheenBottom = Color(0x05FFFFFF);
  static const Color dockRim = Color(0x1FFFFFFF);
  static const Color dockRimTop = Color(0x47FFFFFF);
  static const Color dockRimBottom = Color(0x0FFFFFFF);
  static const Color dockGlow = Color(0x09FFFFFF);
  static const Color dockEdgeLit = Color(0x6BFFFFFF);
  static const Color dockEdgeOff = Color(0x00FFFFFF);
  static const Color dockDrop = Color(0x6B000000);
  static const Color dockDropNear = Color(0x40000000);
  // The lens on the chosen tab.
  static const Color lensTop = Color(0x29FFFFFF);
  static const Color lensBottom = Color(0x14FFFFFF);
  static const Color lensRimTop = Color(0x57FFFFFF);
  static const Color lensRim = Color(0x14FFFFFF);
  static const Color lensDrop = Color(0x2E000000);

  // Choice lists and step screens
  static const Color selectRing = Color(0xCC545458); // rgba(84,84,88,.8)
  static const Color progressTrack = Color(0x1AFFFFFF); // rgba(255,255,255,.1)
  // Big composer text field: placeholder, the rule under it, quiet labels.
  static const Color fieldHint = Color(0x47F7F5F1); // rgba(247,245,241,.28)
  static const Color fieldRule = Color(0x80545458); // rgba(84,84,88,.5)
  static const Color textTertiary = Color(0x73EBEBF5); // rgba(235,235,245,.45)
  // Success (the "reason is ready" seal).
  static const Color success = Color(0xFF30D158);

  // Alarm mark on a reason whose alarm is switched off.
  static const Color badgeOff = Color(0xFF3A3A3C);

  // Settings
  static const Color danger = Color(0xFFFF453A);
  static const Color divider = Color(0xA6545458); // rgba(84,84,88,.65)

  /// iOS's quiet control fill: the clock wheel's band, free day circles, a segmented
  /// control's track, a sheet's close chip.
  static const Color controlFill = Color(0x3D767680); // rgba(118,118,128,.24)
  static const Color toggleOn = Color(0xFF30D158);
  static const Color toggleOff = Color(0x52787880); // rgba(120,120,128,.32)
  // The warm glow at the bottom of the Settings screen, light to dark.
  static const Color horizonLight = Color(0xFFF4C9A2);
  static const Color horizonMid = Color(0xFFE7B563);
  static const Color horizonDark = Color(0xFFC96B4B);

  /// The ringing screen (iOS): its sky, top to bottom, the Snooze pill and the ink of
  /// the white Stop pill.
  static const Color ringingSkyTop = Color(0xFF2869D9);
  static const Color ringingSkyUpper = Color(0xFF5D94E6);
  static const Color ringingSkyLower = Color(0xFF90B9ED);
  static const Color ringingSkyBottom = Color(0xFFBDD7F5);
  static const Color snooze = Color(0xFF1FB247);
  static const Color stopInk = Color(0xFF1E1E1E);

  /// A sheet's backdrop (and its shadow).
  static const Color scrim = Color(0x80000000);

  /// The round clear button at the end of a text field.
  static const Color clearButton = Color(0x52EBEBF5); // rgba(235,235,245,.32)

  /// The outline of a quiet chip (the topic step's "More").
  static const Color chipOutline = Color(0x29F7F5F1); // rgba(247,245,241,.16)

  /// A page dot that is not the current one.
  static const Color dotIdle = Color(0x40EBEBF5); // rgba(235,235,245,.25)

  /// The prototype's newer flat cards (alarm cards, the onboarding): a deeper fill
  /// than [cardColor], a 1 pt [cardEdge] round it, and its solid greys.
  static const Color cardDeep = Color(0xFF121212);
  static const Color cardEdge = Color(0xFF1E1E1E);
  static const Color textGrey = Color(0xFFA3A3A3);
  static const Color textGreyDim = Color(0xFF6F6F6F);
  static const Color hairline = Color(0x14FFFFFF); // rgba(255,255,255,.08)

  /// iOS systemGray: a chosen day on an alarm that is switched off.
  static const Color systemGray = Color(0xFF8E8E93);

  /// The dashed ring of a day another alarm time already rings on.
  static const Color dayAwayEdge = Color(0x47EBEBF5); // rgba(235,235,245,.28)

  // The onboarding (its blooms, glows, sheets and demo phone parts).
  static const Color accentSoft = Color(0x24FF9A3C);
  static const Color alarmLit = Color(0x2EFF9A3C);
  static const Color appIconGlow = Color(0x47FF9A3C);
  static const Color appIconRim = Color(0x1FFFFFFF);
  static const Color barTrack = Color(0x2EFFFFFF);
  static const Color primaryLight = Color(0xFFFFB774);
  static const Color primaryDeep = Color(0xFFD9781F);
  static const Color primaryDeeper = Color(0xFFA85A14);
  static const Color bloomBlue = Color(0xFF6F93BE);
  static const Color bloomLilac = Color(0xFF9490BE);
  static const Color bloomRose = Color(0xFFC97BAE);
  static const Color lilacLight = Color(0xFFC9C6EC);

  /// A sample's waveform: its unplayed bars and the clock beside it.
  static const Color waveBar = Color(0x59A9A7C6);
  static const Color waveMuted = Color(0xFF8A87AE);
  static const Color beckon = Color(0xE6FF9A3C);
  static const Color clockKnobShadow = Color(0x40000000);
  static const Color glassEdge = Color(0x17FFFFFF);
  static const Color glassFill = Color(0x06FFFFFF);
  static const Color grabber = Color(0x33FFFFFF);
  static const Color holdEdge = Color(0x99FF9A3C);
  static const Color holdGlow = Color(0x80FF9A3C);
  static const Color kickShadow = Color(0x73000000);
  static const Color knobCatch = Color(0x8CFFD68C);
  static const Color knobDark = Color(0xFF161618);
  static const Color knobMid = Color(0xFF232325);
  static const Color knobShadow = Color(0x8C000000);
  static const Color lyricHalo = Color(0x8CFFB774);
  static const Color noticeText = Color(0xFFDDDDDD);
  static const Color offerCardEdge = Color(0x73FF9A3C);
  static const Color offerCardFill = Color(0x14FF9A3C);
  static const Color offerSheet = Color(0xF0111111);
  static const Color offerSheetEdge = Color(0x14FFFFFF);
  static const Color offerVeil = Color(0x6B000000);
  static const Color onSelected2 = Color(0xFF555555);
  static const Color pickRing = Color(0x4CFFFFFF);
  static const Color playSweep = Color(0x73FFFFFF);
  static const Color segShadow = Color(0x2E000000);
  static const Color selected2 = Color(0xFFF1F1F1);
  static const Color silentOn = Color(0xFF5E5CE6);
  static const Color slideShine = Color(0xFFF2F2F7);
  static const Color slideWakeColor = Color(0xBFFF9A3C);
  static const Color teaseGlow = Color(0xB2FF9A3C);
  static const Color ringTitle = Color(0xFF98989D);
  static const Color writePlaceholder = Color(0x47FFFFFF);
  static const Color yearDot = Color(0x24FFFFFF);

  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;

  /// A tint the server sent as an ARGB int (an area's, a voice's); the brand colour
  /// when it sent none.
  static Color tintOf(int? argb) => argb == null ? primary : Color(argb);
}
