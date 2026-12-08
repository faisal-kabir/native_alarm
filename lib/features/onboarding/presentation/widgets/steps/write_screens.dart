import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/domain/entities/purpose_text.dart';
import 'package:eala/features/onboarding/presentation/widgets/act2_badges.dart';
import 'package:eala/core/speech/dictation_controller.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/answer_chip.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/write_line.dart';
import 'package:flutter/widgets.dart';

bool _never(String _) => false;

/// Act2.jsx `Words` (09): the goal in a sentence or two, typed or said, or
/// started from one of the area's three.
class WordsScreen extends StatelessWidget {
  const WordsScreen({
    required this.onBack,
    required this.onNext,
    required this.value,
    required this.onChange,
    required this.dictation,
    required this.goals,
    this.progress = defaultProgress,
    this.isCrisis = _never,
    this.onCrisis,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;
  final String value;
  final ValueChanged<String> onChange;
  final DictationController dictation;

  /// The server's goal suggestions for the chosen area.
  final List<String> goals;
  final double progress;

  /// Onboarding's place for it, out of 100.
  static const double defaultProgress = 53;

  /// `isCrisis` (INPUT_SAFETY): words that need care, not a goal.
  final bool Function(String text) isCrisis;

  /// Such words were submitted: the flow opens crisis support.
  final VoidCallback? onCrisis;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return _WriteScreen(
      bloom: BloomTone.cool,
      progress: progress,
      badge: Act2Badge.pencil,
      kick: strings.onboarding_kicker_building,
      title: marked(strings.onboarding_words_title),
      sub: strings.onboarding_words_sub,
      label: strings.onboarding_words_label,
      placeholder: strings.onboarding_write_hint,
      lineHeight: 29,
      fills: [for (final g in goals) (g, g)],
      ready: PurposeText.ready,
      onBack: onBack,
      onNext: onNext,
      value: value,
      onChange: onChange,
      dictation: dictation,
      isCrisis: isCrisis,
      onCrisis: onCrisis,
    );
  }
}

/// Act2.jsx `Reason` (10): why it matters, the words Eala says when they
/// want five more minutes.
class ReasonScreen extends StatelessWidget {
  const ReasonScreen({
    required this.onBack,
    required this.onNext,
    required this.value,
    required this.onChange,
    required this.dictation,
    required this.whys,
    this.progress = defaultProgress,
    this.isCrisis = _never,
    this.onCrisis,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;
  final String value;
  final ValueChanged<String> onChange;
  final DictationController dictation;

  /// The server's reasons for the chosen area.
  final List<String> whys;
  final double progress;

  /// Onboarding's place for it, out of 100.
  static const double defaultProgress = 57;
  final bool Function(String text) isCrisis;
  final VoidCallback? onCrisis;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return _WriteScreen(
      bloom: BloomTone.dusk,
      progress: progress,
      badge: Act2Badge.heart,
      kick: strings.onboarding_reason_kicker,
      title: marked(strings.onboarding_reason_title),
      sub: strings.onboarding_reason_sub,
      label: strings.onboarding_reason_label,
      placeholder: strings.onboarding_write_hint,
      lineHeight: 26,
      fills: [for (final w in whys) (w, w.endsWith('.') ? w : '$w.')],
      ready: PurposeText.whyReady,
      onBack: onBack,
      onNext: onNext,
      value: value,
      onChange: onChange,
      dictation: dictation,
      isCrisis: isCrisis,
      onCrisis: onCrisis,
    );
  }
}

/// The two writing screens' shared body (`useAnswer` + layout).
class _WriteScreen extends StatefulWidget {
  const _WriteScreen({
    required this.bloom,
    required this.progress,
    required this.badge,
    required this.kick,
    required this.title,
    required this.sub,
    required this.label,
    required this.placeholder,
    required this.lineHeight,
    required this.fills,
    required this.ready,
    required this.onBack,
    required this.onNext,
    required this.value,
    required this.onChange,
    required this.dictation,
    required this.isCrisis,
    required this.onCrisis,
  });

  final BloomTone bloom;
  final double progress;
  final Act2Badge badge;
  final String kick;
  final List<String> title;
  final String sub;
  final String label;
  final String placeholder;

  final double lineHeight;
  final List<(String, String)> fills;
  final bool Function(String text) ready;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final String value;
  final ValueChanged<String> onChange;
  final DictationController dictation;
  final bool Function(String text) isCrisis;
  final VoidCallback? onCrisis;

  @override
  State<_WriteScreen> createState() => _WriteScreenState();
}

class _WriteScreenState extends State<_WriteScreen> {
  late final _text = TextEditingController(text: widget.value)
    ..addListener(_changed);

  void _changed() {
    if (_text.text != widget.value) widget.onChange(_text.text);
    setState(() {});
  }

  @override
  void didUpdateWidget(_WriteScreen old) {
    super.didUpdateWidget(old);
    // Cleared from outside (crisis support's Continue).
    if (widget.value != _text.text) _set(widget.value);
  }

  @override
  void dispose() {
    if (widget.dictation.listening) widget.dictation.cancel();
    _text.dispose();
    super.dispose();
  }

  void _set(String text) => _text.value = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );

  void _listen() {
    HapticFeedback.lightImpact().ignore();
    widget.dictation
      ..onFinished = (said) {
        final prev = _text.text.trim();
        _set(PurposeText.clip(prev.isEmpty ? said : '$prev $said'));
      }
      ..start().ignore();
  }

  void _go() {
    HapticFeedback.lightImpact().ignore();
    if (widget.isCrisis(_text.text)) {
      widget.onCrisis?.call();
      return;
    }
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    final clean = _text.text.trim();
    return OnboardingScreen(
      bloom: Bloom(tone: widget.bloom),
      children: [
        StepTopBar(
          progress: widget.progress / 100,
          onBack: widget.onBack,
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: OnboardingInApp.of(context) ? 12.h : 34.h),
        Act2BadgeView(widget.badge),
        StepKicker(widget.kick),
        StepTitle(widget.title),
        StepSub(widget.sub),
        WriteLine(
          controller: _text,
          label: widget.label,
          placeholder: widget.placeholder,
          dictation: widget.dictation,
          onMic: _listen,
          lineHeight: widget.lineHeight,
        ),
        ListenableBuilder(
          listenable: widget.dictation,
          builder: (context, _) =>
              widget.dictation.listening || clean.isNotEmpty
              ? const SizedBox.shrink()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 24.h),
                    Text(
                      appLanguage(context).onboarding_write_starters,
                      textAlign: TextAlign.center,
                      style: statLabel(context),
                    ),
                    SizedBox(height: 10.h),
                    ChipPyramid(items: widget.fills, onPick: _set),
                  ],
                ),
        ),
        OnboardingCta(
          children: [
            PillButton(
              label: appLanguage(context).common_continue,
              enabled: widget.ready(clean),
              onPressed: _go,
            ),
          ],
        ),
      ],
    );
  }
}
