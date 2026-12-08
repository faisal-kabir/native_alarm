import 'package:eala/core/widgets/ghost_button.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/act2_badges.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/material.dart';

/// Act2.jsx `Name` (07): what Eala should call them, or no name at all.
class NameScreen extends StatefulWidget {
  const NameScreen({
    required this.onBack,
    required this.onNext,
    required this.value,
    required this.onChange,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;
  final String value;
  final ValueChanged<String> onChange;

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  late final _name = TextEditingController(text: widget.value);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final input = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 24.spMin,
          fontWeight: Dimension.textMedium,
          letterSpacing: -0.5,
        )
        .inter;
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(tone: BloomTone.cool),
      children: [
        StepTopBar(
          progress: 0.43,
          onBack: widget.onBack,
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: 34.h),
        const Act2BadgeView(Act2Badge.person),
        StepKicker(strings.onboarding_kicker_building),
        StepTitle(marked(strings.onboarding_name_title)),
        SizedBox(height: 30.h),
        OnboardingCard(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Semantics(
            label: strings.onboarding_name_label,
            child: TextField(
              controller: _name,
              onChanged: (v) {
                widget.onChange(v);
                setState(() {});
              },
              autofillHints: const [AutofillHints.givenName],
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              // Return with a name moves on, as the Continue under the keyboard would.
              onSubmitted: (v) {
                if (v.trim().isNotEmpty) widget.onNext();
              },
              onTapOutside: (_) =>
                  FocusManager.instance.primaryFocus?.unfocus(),
              style: input.copyWith(color: AppColor.white),
              cursorColor: AppColor.primary,
              keyboardAppearance: Brightness.dark,
              decoration: InputDecoration.collapsed(
                hintText: strings.onboarding_name_hint,
                hintStyle: input.copyWith(color: AppColor.textGreyDim),
              ),
            ),
          ),
        ),
        OnboardingCta(
          children: [
            PillButton(
              label: strings.common_continue,
              enabled: _name.text.trim().isNotEmpty,
              onPressed: widget.onNext,
            ),
            GhostButton(
              label: strings.onboarding_name_skip,
              color: AppColor.white,
              onPressed: () {
                widget.onChange('');
                widget.onNext();
              },
            ),
          ],
        ),
      ],
    );
  }
}
