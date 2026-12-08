import 'package:eala/core/widgets/rise_in.dart';
import 'package:eala/core/widgets/ghost_button.dart';
import 'package:flutter/services.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/l10n/app_localizations.dart';
import 'package:eala/main.dart';

import 'dart:async';
import 'dart:ui' as ui;

import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/features/onboarding/domain/entities/recorded_message.dart';
import 'package:eala/features/onboarding/presentation/widgets/message_player.dart';
import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/features/onboarding/presentation/widgets/scrub_wave.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

const _msgAutoplay = Duration(milliseconds: 800);
const _msgHeadIn = Duration(milliseconds: 150);
const _msgHeadTop = 128.0;
const _msgBodyIn = Duration(milliseconds: 400);
const _lyricRestWords = 26;
const _msgPlayerIn = Duration(milliseconds: 650);
const _msgPlayTop = 3.0;
const _msgPlayPressed = 0.88;
const _msgPlay = 46.0;
const _lyricLight = Duration(milliseconds: 350);
const _lyricHaloFade = Duration(milliseconds: 600);
const _lyricHaloBlur = 18.0;
const _lyricRestMask = [0.1, 0.95];
const _lyricRestBlur = 5.0;
const _lyricRestHeight = 66.0;
const _teaseIn = Duration(milliseconds: 800);
const _teaseGlowTime = Duration(milliseconds: 2400);
const _teaseGlowDelay = Duration(milliseconds: 200);
const _teaseBlur = 4.0;
const _teaseGlowBlur = 18.0;
const _teaseLift = 6.0;

/// Act3.jsx `Hear` (14): their first message, set as the app's message
/// screen. The date small and grey, the goal as the title, the words lit
/// as they are spoken, the player at the foot. A teaser: it plays to the
/// end of the sentence in flight at 10 s, then stops; the rest waits,
/// blurred, for the alarm.
///
/// The recorded business message stands in for the one Eala will write
/// (the prototype's placeholder). Silent until Phase 5 plays it, with
/// the soundtrack under it and both fading out together.
class HearScreen extends StatefulWidget {
  const HearScreen({
    required this.wake,
    required this.days,
    required this.goal,
    required this.newPlayer,
    required this.onNext,
    required this.onTweak,
    required this.message,
    super.key,
  });

  final AlarmTime wake;

  /// The days it rings (0 = Sunday).
  final Set<int> days;

  /// The title: their area, or "Your goal".
  final String goal;

  /// Makes the player for [message]; the screen disposes it.
  final MessagePlayer Function(RecordedMessage message) newPlayer;
  final VoidCallback onNext;
  final VoidCallback onTweak;
  final RecordedMessage message;

  @override
  State<HearScreen> createState() => _HearScreenState();
}

class _HearScreenState extends State<HearScreen> {
  late final MessagePlayer _player = widget.newPlayer(widget.message)
    ..addListener(_heard);
  late final List<String> _words = widget.message.words;
  late final MessageTease _tease = MessageTease.of(widget.message);
  Timer? _start;
  double _pos = 0;
  bool _ended = false;
  bool _scrubbing = false;
  bool _wasPlaying = false;

  @override
  void initState() {
    super.initState();
    _start = Timer(_msgAutoplay, _player.play);
  }

  @override
  void dispose() {
    _start?.cancel();
    _player
      ..removeListener(_heard)
      ..dispose();
    super.dispose();
  }

  /// Follows the player; stops it at the tease.
  void _heard() {
    final t = _player.position;
    setState(() {
      if (!_scrubbing) _pos = t < _tease.at ? t : _tease.at;
      if (_player.playing) _ended = false;
    });
    if (t >= _tease.at && _player.playing) {
      _player.pause();
      setState(() {
        _pos = _tease.at;
        _ended = true;
      });
    }
  }

  void _toggle() {
    HapticFeedback.lightImpact().ignore();
    if (_player.playing) {
      _player.pause();
      return;
    }
    if (_ended || _player.position >= _tease.at) {
      _player.seek(0);
      setState(() => _pos = 0);
    }
    _player.play();
  }

  void _seek(double t) {
    final c = t.clamp(0, _tease.at - 0.2).toDouble();
    _player.seek(c);
    setState(() {
      _pos = c;
      _ended = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final playing = _player.playing;
    final said = _ended
        ? _tease.words
        : wordsSpokenAt(
            _words,
            _pos,
            widget.message.duration,
            widget.message.marks,
          ).clamp(0, _tease.words);
    final strings = appLanguage(context);
    final day = _firstRing(
      strings,
      DateTime.now(),
      widget.wake.minutesOfDay ~/ 60,
      widget.wake.minute,
      widget.days,
    );
    final lyric = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 25.spMin,
          fontWeight: Dimension.textSemiBold,
          letterSpacing: -0.45,
          height: 33 / 25,
        )
        .inter;
    return OnboardingScreen(
      bloom: const Bloom(),
      children: [
        RiseIn(
          delay: _msgHeadIn,
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: Padding(
            padding: REdgeInsets.only(top: _msgHeadTop),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 2.h,
              children: [
                Text(
                  strings.onboarding_hear_date(day, widget.wake.label),
                  style: appTheme(context).textTheme.bodyMedium!
                      .copyWith(
                        fontSize: 15.spMin,
                        fontWeight: Dimension.textSemiBold,
                        letterSpacing: -0.2,
                        color: AppColor.textGrey,
                      )
                      .inter,
                ),
                Semantics(
                  header: true,
                  child: Text(
                    widget.goal,
                    style: appTheme(context).textTheme.bodyMedium!
                        .copyWith(
                          fontSize: 34.spMin,
                          fontWeight: Dimension.textSemiBold,
                          letterSpacing: -0.6,
                          height: 40 / 34,
                          color: AppColor.white,
                        )
                        .inter,
                  ),
                ),
              ],
            ),
          ),
        ),
        RiseIn(
          delay: _msgBodyIn,
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: Padding(
            padding: REdgeInsets.only(top: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 4.h,
              children: [
                _Lyrics(
                  words: _words.sublist(0, _tease.words),
                  said: said,
                  playing: playing,
                  style: lyric,
                ),
                _Rest(
                  text: _words
                      .skip(_tease.words)
                      .take(_lyricRestWords)
                      .join(' '),
                  style: lyric.copyWith(color: AppColor.clearButton),
                ),
              ],
            ),
          ),
        ),
        OnboardingCta(
          children: [
            RiseIn(
              delay: _msgPlayerIn,
              duration: const Duration(milliseconds: 700),
              dy: 14,
              blur: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 14.w,
                      children: [
                        Padding(
                          padding: REdgeInsets.only(top: _msgPlayTop),
                          child: _PlayButton(
                            playing: playing,
                            ended: _ended,
                            onTap: _toggle,
                          ),
                        ),
                        Expanded(
                          child: ScrubWave(
                            id: 'fresh-first',
                            duration: _tease.at,
                            position: _pos,
                            progress: (_pos / _tease.at).clamp(0, 1),
                            playing: playing,
                            tick: _pos * 6,
                            onStart: () {
                              _scrubbing = true;
                              _wasPlaying = playing;
                              _player.pause();
                            },
                            onSeek: _seek,
                            onEnd: () {
                              _scrubbing = false;
                              if (_wasPlaying) _player.play();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  _Tease(on: _ended),
                  PillButton(
                    label: strings.onboarding_hear_button,
                    enabled: true,
                    onPressed: widget.onNext,
                  ),
                  GhostButton(
                    label: strings.onboarding_hear_tweak,
                    color: AppColor.white,
                    onPressed: widget.onTweak,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// `.x-msg-play`: the orange play button, black glyph; 88 % pressed on
/// framer's spring.
class _PlayButton extends StatefulWidget {
  const _PlayButton({
    required this.playing,
    required this.ended,
    required this.onTap,
  });

  final bool playing;
  final bool ended;
  final VoidCallback onTap;

  @override
  State<_PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<_PlayButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController.unbounded(
    vsync: this,
  );

  void _to(double target) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _t.value = target;
      return;
    }
    _t
        .animateWith(
          SpringSimulation(
            AppMotion.framerDefaultScale,
            _t.value,
            target,
            _t.velocity,
          ),
        )
        .ignore();
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glyph = widget.playing
        ? Assets.icons.voice.pause
        : widget.ended
        ? Assets.icons.voice.replay
        : Assets.icons.voice.play;
    final label = widget.playing
        ? appLanguage(context).onboarding_hear_pause
        : widget.ended
        ? appLanguage(context).onboarding_hear_again
        : appLanguage(context).onboarding_hear_play;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: widget.onTap,
      child: GestureDetector(
        onTapDown: (_) => _to(1),
        onTapUp: (_) => _to(0),
        onTapCancel: () => _to(0),
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _t,
          builder: (context, child) => Transform.scale(
            scale: 1 - (1 - _msgPlayPressed) * _t.value,
            child: child,
          ),
          child: Container(
            width: _msgPlay.w,
            height: _msgPlay.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColor.primary,
              shape: BoxShape.circle,
            ),
            child: AppSvgIcon(glyph, size: 18.r, color: AppColor.onPrimary),
          ),
        ),
      ),
    );
  }
}

/// `.x-lyrics`: the teaser's words, each turning white (0.35 s) once
/// spoken; the one being said right now glows warm (0.6 s).
class _Lyrics extends StatefulWidget {
  const _Lyrics({
    required this.words,
    required this.said,
    required this.playing,
    required this.style,
  });

  final List<String> words;
  final int said;
  final bool playing;
  final TextStyle style;

  @override
  State<_Lyrics> createState() => _LyricsState();
}

/// One property of one word, easing toward its target.
final class _Fade {
  double from = 0;
  double to = 0;
  Duration start = Duration.zero;

  double at(Duration now, Duration length) {
    final k = length == Duration.zero
        ? 1.0
        : ((now - start).inMicroseconds / length.inMicroseconds).clamp(0, 1);
    return from + (to - from) * AppMotion.cssEase.transform(k.toDouble());
  }

  bool done(Duration now, Duration length) => now - start >= length;
}

class _LyricsState extends State<_Lyrics> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker((_) => _frame());
  final Stopwatch _clock = Stopwatch()..start();
  late final List<_Fade> _lit = [for (final _ in widget.words) _Fade()];
  late final List<_Fade> _now = [for (final _ in widget.words) _Fade()];

  Duration get _light => AppMotion.resolve(context, _lyricLight);
  Duration get _halo => AppMotion.resolve(context, _lyricHaloFade);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _retarget();
  }

  @override
  void didUpdateWidget(_Lyrics old) {
    super.didUpdateWidget(old);
    _retarget();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _retarget() {
    final now = _clock.elapsed;
    var moved = false;
    for (var i = 0; i < widget.words.length; i++) {
      final lit = i < widget.said ? 1.0 : 0.0;
      final glow = i == widget.said - 1 && widget.playing ? 1.0 : 0.0;
      if (_lit[i].to != lit) {
        _lit[i]
          ..from = _lit[i].at(now, _light)
          ..to = lit
          ..start = now;
        moved = true;
      }
      if (_now[i].to != glow) {
        _now[i]
          ..from = _now[i].at(now, _halo)
          ..to = glow
          ..start = now;
        moved = true;
      }
    }
    if (moved && !_ticker.isActive) _ticker.start().ignore();
  }

  void _frame() {
    final now = _clock.elapsed;
    setState(() {});
    final settled = [
      for (final f in _lit) f.done(now, _light),
      for (final f in _now) f.done(now, _halo),
    ].every((d) => d);
    if (settled) _ticker.stop();
  }

  @override
  Widget build(BuildContext context) {
    final now = _clock.elapsed;
    return Semantics(
      label: widget.words.join(' '),
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          children: [
            for (final (i, w) in widget.words.indexed)
              TextSpan(
                text: '$w ',
                style: TextStyle(
                  color: Color.lerp(
                    AppColor.dayAwayEdge,
                    AppColor.white,
                    _lit[i].at(now, _light),
                  ),
                  shadows: [
                    cssTextShadow(
                      AppColor.lyricHalo.withValues(
                        alpha: AppColor.lyricHalo.a * _now[i].at(now, _halo),
                      ),
                      blur: _lyricHaloBlur * _now[i].at(now, _halo),
                    ),
                  ],
                ),
              ),
          ],
        ),
        style: widget.style.copyWith(color: AppColor.dayAwayEdge),
      ),
    );
  }
}

/// `.x-rest`: the words after the teaser, 66 tall at most, blurred and
/// fading out down the box.
class _Rest extends StatelessWidget {
  const _Rest({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => ui.Gradient.linear(
        rect.topCenter,
        rect.bottomCenter,
        const [AppColor.onPrimary, AppColor.transparent],
        _lyricRestMask,
      ),
      child: ImageFiltered(
        imageFilter: ui.ImageFilter.blur(
          sigmaX: _lyricRestBlur,
          sigmaY: _lyricRestBlur,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: _lyricRestHeight.h),
          child: ClipRect(child: Text(text, style: style)),
        ),
      ),
    ),
  );
}

/// `.x-tease`: the line under the player, its 20 pt slot held empty until
/// the preview stops, then rising in (0.8 s) and glowing once.
class _Tease extends StatefulWidget {
  const _Tease({required this.on});

  final bool on;

  @override
  State<_Tease> createState() => _TeaseState();
}

class _TeaseState extends State<_Tease> with TickerProviderStateMixin {
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: _teaseIn,
    value: widget.on ? 1 : 0,
  );
  late final AnimationController _glow = AnimationController(
    vsync: this,
    duration: _teaseGlowTime,
  );
  Timer? _glowStart;

  @override
  void didUpdateWidget(_Tease old) {
    super.didUpdateWidget(old);
    if (widget.on == old.on) return;
    final reduced = MediaQuery.disableAnimationsOf(context);
    _glowStart?.cancel();
    if (widget.on) {
      if (reduced) {
        _in.value = 1;
        return;
      }
      _in.forward().ignore();
      _glow.value = 0;
      _glowStart = Timer(
        _teaseGlowDelay,
        () => _glow.forward(from: 0).ignore(),
      );
    } else {
      _glow.value = 0;
      if (reduced) {
        _in.value = 0;
      } else {
        _in.reverse().ignore();
      }
    }
  }

  @override
  void dispose() {
    _glowStart?.cancel();
    _in.dispose();
    _glow.dispose();
    super.dispose();
  }

  /// `fxTeaseGlow`: up to its peak at 35 %, then out, ease-out overall.
  static double _glowAt(double t) {
    if (t <= 0 || t >= 1) return 0;
    final e = AppMotion.framerEaseOut.transform(t);
    return e < 0.35 ? e / 0.35 : (1 - e) / 0.65;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(top: 14, bottom: 16),
      child: SizedBox(
        height: 20.h,
        child: Semantics(
          liveRegion: true,
          child: AnimatedBuilder(
            animation: Listenable.merge([_in, _glow]),
            builder: (context, _) {
              final k = AppMotion.cssEase.transform(_in.value);
              final lift = AppMotion.easeOut.transform(_in.value);
              final g = _glowAt(_glow.value);
              final blur = _teaseBlur * (1 - k);
              Widget line = Text(
                appLanguage(context).onboarding_hear_rest,
                textAlign: TextAlign.center,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 15.spMin,
                      fontWeight: Dimension.textSemiBold,
                      height: 20 / 15,
                      color: AppColor.primary,
                      shadows: [
                        cssTextShadow(
                          AppColor.teaseGlow.withValues(
                            alpha: AppColor.teaseGlow.a * g,
                          ),
                          blur: _teaseGlowBlur * g,
                        ),
                      ],
                    )
                    .inter,
              );
              if (blur > 0.01) {
                line = ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                  child: line,
                );
              }
              return Opacity(
                opacity: k,
                child: Transform.translate(
                  offset: Offset(0, _teaseLift * (1 - lift)),
                  child: line,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The first day an alarm at [hour]:[minute] (24 h) on [days] (0 = Sunday)
/// rings after [now]: "Today", "Tomorrow" or the weekday ("Mon");
/// "Tomorrow" if none within a week.
String _firstRing(
  AppLocalizations strings,
  DateTime now,
  int hour,
  int minute,
  Set<int> days,
) {
  for (var k = 0; k < 8; k++) {
    final d = DateTime(now.year, now.month, now.day + k, hour, minute);
    if (days.contains(d.weekday % 7) && d.isAfter(now)) {
      return switch (k) {
        0 => strings.onboarding_today,
        1 => strings.my_alarms_tomorrow,
        _ => strings.day_short.split(',')[d.weekday % 7],
      };
    }
  }
  return strings.my_alarms_tomorrow;
}
