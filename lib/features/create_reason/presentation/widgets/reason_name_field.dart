import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/dimension.dart';
import '../../../../core/widgets/app_svg_icon.dart';
import '../../../../core/widgets/spring_in.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../main.dart';

/// A reason's name, editable in place.
///
/// * At rest: the name (17 / semibold) with a small round pencil chip beside it.
/// * A tap anywhere on it opens it; the caret goes to the END of the name (a tap on
///   the text itself keeps its own caret), never selecting everything.
/// * While open the chip becomes an orange round check (the visible "done"), a thin
///   orange line fades in under the text, the row grows a little. Keyboard "done", the
///   check and a tap anywhere else all save; Escape puts the old name back.
/// * An empty or unchanged name is dropped (the old one comes back); a real change
///   goes to [onCommit] with one light haptic.
/// * The field is as wide as its text (8 to 24 characters' worth), never wider than
///   the row; at rest a long name ends in "…".
///
/// [large] is the same field as a page heading (the reason's own screen): 34 / bold,
/// filling the row, a 30 chip (14 pencil) that becomes a 32 check, the row the same
/// height open or not.
class ReasonNameField extends StatefulWidget {
  const ReasonNameField({
    super.key,
    required this.value,
    required this.onCommit,
    this.large = false,
  });

  final String value;
  final bool large;

  /// The trimmed new name, only when it is non-empty and different.
  final ValueChanged<String> onCommit;

  @override
  State<ReasonNameField> createState() => _ReasonNameFieldState();
}

class _ReasonNameFieldState extends State<ReasonNameField> {
  late final TextEditingController _c = TextEditingController(
    text: widget.value,
  );
  final FocusNode _focus = FocusNode();
  bool _naming = false;
  bool _cancelled = false;

  /// A touch that landed on the text itself keeps its own caret.
  bool _onText = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_focusChanged);
  }

  @override
  void didUpdateWidget(ReasonNameField old) {
    super.didUpdateWidget(old);
    // Also when the value came back unchanged (a rename that failed fast).
    if (!_naming && _c.text != widget.value) {
      _c.text = widget.value;
    }
  }

  @override
  void dispose() {
    _focus
      ..removeListener(_focusChanged)
      ..dispose();
    _c.dispose();
    super.dispose();
  }

  void _focusChanged() {
    if (_focus.hasFocus) {
      setState(() => _naming = true);
      if (!_onText) {
        // The platform places its own caret after focus; move it on the next frame.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_focus.hasFocus) return;
          _c.selection = TextSelection.collapsed(offset: _c.text.length);
        });
      }
    } else {
      _finish();
    }
  }

  void _finish() {
    setState(() => _naming = false);
    _onText = false;
    if (_cancelled) {
      _cancelled = false;
      _c.text = widget.value;
      return;
    }
    final clean = _c.text.trim();
    if (clean.isNotEmpty && clean != widget.value) {
      HapticFeedback.lightImpact();
      _c.text = clean;
      widget.onCommit(clean);
    } else {
      _c.text = widget.value;
    }
  }

  /// Width of the field: (clamp(characters, 8, 24) * 0.56 + 0.4) em of the text.
  double _width(double room, double fontSize) {
    final n = _c.text.length.clamp(8, 24);
    return ((n * 0.56 + 0.4) * fontSize).clamp(0.0, room);
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final large = widget.large;
    final fontSize = (large ? 28 : 17).spMin;
    final style = large
        ? appTheme(context).textTheme.headlineLarge!.copyWith(
            fontSize: fontSize,
            fontWeight: Dimension.textMedium,
            height: 1.12,
            letterSpacing: -0.2,
            color: AppColor.textColor,
          ).inter
        : appTheme(context).textTheme.titleMedium!.copyWith(
            fontSize: fontSize,
            height: 20 / 17,
            letterSpacing: -0.2,
            color: AppColor.textColor,
          );
    final chip = (_naming ? (large ? 32 : 30) : (large ? 30 : 26)).r;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (!_focus.hasFocus) _focus.requestFocus();
      },
      child: LayoutBuilder(
        builder: (context, constraints) => ListenableBuilder(
          listenable: _c,
          builder: (context, _) {
            final room = (constraints.maxWidth - 6.w - chip).clamp(0.0, 1e9);
            final input = Semantics(
              container: true,
              label: strings.reason_name_label,
              child: _input(style),
            );
            return Row(
              // A large name wraps; its chip stays by the first line.
              crossAxisAlignment: large
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              mainAxisSize: large ? MainAxisSize.max : MainAxisSize.min,
              children: [
                if (large)
                  Expanded(child: input)
                else
                  SizedBox(width: _width(room, fontSize), child: input),
                SizedBox(width: 6.w),
                _naming
                    ? SpringIn(
                        key: const ValueKey('save'),
                        spring: const SpringDescription(
                          mass: 1,
                          stiffness: 520,
                          damping: 22,
                        ),
                        child: _SaveButton(
                          label: strings.reason_name_save,
                          size: chip,
                          onTap: _focus.unfocus,
                        ),
                      )
                    : SpringIn(
                        key: const ValueKey('edit'),
                        spring: const SpringDescription(
                          mass: 1,
                          stiffness: 520,
                          damping: 26,
                        ),
                        child: ExcludeSemantics(
                          child: _PencilChip(
                            size: chip,
                            icon: (large ? 14 : 12).r,
                          ),
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _input(TextStyle style) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.ease,
      // A large name takes the lines it needs.
      height: widget.large ? null : 23.h,
      padding: REdgeInsets.symmetric(vertical: 1),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColor.primary.withValues(alpha: _naming ? 0.55 : 0),
          ),
        ),
      ),
      child: Focus(
        onKeyEvent: (_, e) {
          if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.escape) {
            _cancelled = true;
            _focus.unfocus();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Listener(
          onPointerDown: (_) => _onText = true,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              // At rest the name is drawn here, so a long one can end in "…".
              if (!_naming)
                IgnorePointer(
                  child: Text(
                    _c.text,
                    maxLines: widget.large ? null : 1,
                    softWrap: widget.large,
                    overflow: widget.large ? null : TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
              TextField(
                controller: _c,
                focusNode: _focus,
                maxLines: widget.large ? null : 1,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  // A pasted line break becomes a space.
                  FilteringTextInputFormatter.deny(
                    RegExp(r'[\r\n]+'),
                    replacementString: ' ',
                  ),
                  LengthLimitingTextInputFormatter(
                    AppConstant.reasonNameMaxLength,
                  ),
                ],
                style: _naming
                    ? style
                    : style.copyWith(color: AppColor.transparent),
                cursorColor: AppColor.primary,
                cursorWidth: 1.5,
                decoration: InputDecoration.collapsed(
                  hintText: appLanguage(context).reason_name_hint,
                  hintStyle: style.copyWith(
                    color: AppColor.textTertiary,
                    fontWeight: Dimension.textRegular,
                  ),
                ),
                onTapOutside: (_) => _focus.unfocus(),
                onSubmitted: (_) => _focus.unfocus(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The small round chip with the pencil: the name can be changed.
class _PencilChip extends StatelessWidget {
  const _PencilChip({required this.size, required this.icon});

  final double size;
  final double icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColor.surfaceSecondary,
        shape: BoxShape.circle,
      ),
      child: AppSvgIcon(
        Assets.icons.pencil,
        size: icon,
        color: AppColor.textSecondary,
      ),
    );
  }
}

/// The orange round "done" button with a black check. It is part of the field's tap
/// region, so tapping it does not count as "a tap elsewhere" (that would close the
/// field and remove the button before the tap lands).
class _SaveButton extends StatefulWidget {
  const _SaveButton({
    required this.label,
    required this.size,
    required this.onTap,
  });

  final String label;
  final double size;
  final VoidCallback onTap;

  @override
  State<_SaveButton> createState() => _SaveButtonState();
}

class _SaveButtonState extends State<_SaveButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return TextFieldTapRegion(
      child: Semantics(
        container: true,
        button: true,
        label: widget.label,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _down = true),
          onTapUp: (_) => setState(() => _down = false),
          onTapCancel: () => setState(() => _down = false),
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _down ? 0.9 : 1,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: Container(
              width: widget.size,
              height: widget.size,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColor.primary,
                shape: BoxShape.circle,
              ),
              child: AppSvgIcon(
                Assets.icons.check,
                size: 15.r,
                color: AppColor.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
