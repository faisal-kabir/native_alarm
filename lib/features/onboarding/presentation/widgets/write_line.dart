import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';

import 'package:eala/features/onboarding/domain/entities/purpose_text.dart';
import 'package:eala/core/speech/dictation_controller.dart';
import 'package:eala/core/widgets/pressable.dart';
import 'package:eala/core/widgets/dictation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _writeGrow = Duration(milliseconds: 180);
const _writeRule = Duration(milliseconds: 500);
const _writeSwap = Duration(milliseconds: 300);

/// `Act2.jsx` `WriteLine`: onboarding's writing line. The words on the page
/// with no box, a mic at the end to say it instead, and an orange rule that
/// fills as the answer grows (full at 40 characters). While [dictation]
/// listens, the line gives way to the `DictationBar`.
class WriteLine extends StatelessWidget {
  const WriteLine({
    required this.controller,
    required this.label,
    required this.placeholder,
    required this.dictation,
    required this.onMic,
    super.key,
    this.lineHeight = 29,
    this.topGap = 30,
    this.focusNode,
    this.onSubmitted,
  });

  final TextEditingController controller;

  /// What a screen reader calls the field.
  final String label;
  final String placeholder;
  final DictationController dictation;

  /// The mic was tapped: start [dictation].
  final VoidCallback onMic;

  /// The words are 20 pt / 500; the line height varies by sheet (29, 26,
  /// 28), and one line always sits centred on the 44 pt mic.
  final double lineHeight;

  /// `margin-top: 30px` (a sheet pulls it up by 18).
  final double topGap;
  final FocusNode? focusNode;

  /// Enter, when it should submit instead of starting a new line.
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(top: topGap),
      child: ListenableBuilder(
        listenable: dictation,
        builder: (context, _) => _WaitSwitch(
          second: dictation.listening,
          first: _Typing(line: this),
          secondChild: DictationBar(controller: dictation),
        ),
      ),
    );
  }
}

class _Typing extends StatelessWidget {
  const _Typing({required this.line});

  final WriteLine line;

  @override
  Widget build(BuildContext context) {
    final pad = ((44 - line.lineHeight) / 2).clamp(0.0, 22.0);
    final style = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 20.spMin,
          fontWeight: Dimension.textMedium,
          letterSpacing: -0.3,
          height: line.lineHeight / 20,
        )
        .inter;
    final submit = line.onSubmitted;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            AnimatedSize(
              duration: AppMotion.resolve(context, _writeGrow),
              curve: AppMotion.cssEase,
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: 44.h),
                child: Padding(
                  padding: REdgeInsets.fromLTRB(0, pad, 52, pad),
                  child: Semantics(
                    label: line.label,
                    child: TextField(
                      controller: line.controller,
                      focusNode: line.focusNode,
                      minLines: 1,
                      maxLines: null,
                      keyboardType: submit == null
                          ? TextInputType.multiline
                          : TextInputType.text,
                      textInputAction: submit == null
                          ? TextInputAction.newline
                          : TextInputAction.done,
                      onSubmitted: submit == null ? null : (_) => submit(),
                      // A tap anywhere else closes the keyboard, so the
                      // Continue under it can be reached.
                      onTapOutside: (_) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(PurposeText.max),
                      ],
                      style: style.copyWith(color: AppColor.white),
                      cursorColor: AppColor.primary,
                      keyboardAppearance: Brightness.dark,
                      decoration: InputDecoration.collapsed(
                        hintText: line.placeholder,
                        hintMaxLines: 4,
                        hintStyle: style.copyWith(
                          color: AppColor.writePlaceholder,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: _Mic(
                onTap: () {
                  HapticFeedback.lightImpact().ignore();
                  line.onMic();
                },
              ),
            ),
          ],
        ),
        ListenableBuilder(
          listenable: line.controller,
          builder: (context, _) => _Rule(text: line.controller.text),
        ),
      ],
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final fill = (text.trim().length / 40).clamp(0.0, 1.0);
    final radius = BorderRadius.all(Radius.circular(2.r));
    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 2.h,
            margin: REdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: AppColor.yearDot,
              borderRadius: radius,
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: fill),
              duration: AppMotion.resolve(context, _writeRule),
              curve: AppMotion.easeOut,
              builder: (context, s, _) => Transform(
                alignment: Alignment.centerLeft,
                transform: Matrix4.diagonal3Values(s, 1, 1),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    borderRadius: radius,
                  ),
                ),
              ),
            ),
          ),
          if (text.length > PurposeText.max * 0.75)
            Padding(
              padding: REdgeInsets.only(top: 6),
              child: Text(
                '${text.length}/${PurposeText.max}',
                textAlign: TextAlign.right,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 13.spMin,
                      fontWeight: Dimension.textRegular,
                      color: AppColor.textGrey,
                    )
                    .inter,
              ),
            ),
        ],
      ),
    );
  }
}

/// fresh.css `.x-mic`: an accent mic on a soft grey disc.
class _Mic extends StatelessWidget {
  const _Mic({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: appLanguage(context).onboarding_write_mic,
      pressedScale: AppMotion.pressScale,
      duration: AppMotion.press,
      curve: AppMotion.pressCurve,
      child: Container(
        width: 44.w,
        height: 44.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColor.progressTrack,
          shape: BoxShape.circle,
        ),
        child: AppSvgIcon(
          Assets.icons.voice.mic,
          size: 19.r,
          color: AppColor.primary,
        ),
      ),
    );
  }
}

/// AnimatePresence `mode="wait"` with an opacity fade: the old child fades
/// out (0.3 s), then the new one fades in.
class _WaitSwitch extends StatefulWidget {
  const _WaitSwitch({
    required this.second,
    required this.first,
    required this.secondChild,
  });

  final bool second;
  final Widget first;
  final Widget secondChild;

  @override
  State<_WaitSwitch> createState() => _WaitSwitchState();
}

class _WaitSwitchState extends State<_WaitSwitch>
    with SingleTickerProviderStateMixin {
  late bool _shown = widget.second;
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: _writeSwap,
    value: 1,
  );

  @override
  void didUpdateWidget(_WaitSwitch old) {
    super.didUpdateWidget(old);
    if (widget.second == old.second) return;
    _fade.duration = AppMotion.resolve(context, _writeSwap);
    unawaited(
      _fade.reverse().orCancel.then((_) {
        if (!mounted) return;
        setState(() => _shown = widget.second);
        _fade.forward();
      }, onError: (Object _) {}),
    );
  }

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _fade,
        curve: AppMotion.framerDefaultEase,
      ),
      child: KeyedSubtree(
        key: ValueKey(_shown),
        child: _shown ? widget.secondChild : widget.first,
      ),
    );
  }
}
