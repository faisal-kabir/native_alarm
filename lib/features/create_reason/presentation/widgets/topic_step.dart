import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/dimension.dart';
import '../../../../core/widgets/app_svg_icon.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../core/widgets/pressable.dart';
import '../../../../core/widgets/step_top_bar.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../main.dart';
import '../../../goal_topic/domain/entities/goal_topic.dart';
import '../../../goal_topic/domain/goal_topic_search.dart';
import '../../../onboarding/presentation/widgets/act2_badges.dart';
import '../../../onboarding/presentation/widgets/answer_chip.dart';
import '../../../onboarding/presentation/widgets/bloom.dart';
import '../../../onboarding/presentation/widgets/onboarding_screen.dart';
import '../bloc/create_reason_bloc.dart';
import '../bloc/create_reason_event.dart';
import '../bloc/create_reason_state.dart';
import 'step_message.dart';

const _fieldHeight = 52.0;
const _chipGap = 8.0;

/// Step 1 of Create Goal (Act2.jsx `Topic`): what the goal is about, a chip (`goal_topic`)
/// or their own words. The chips come in steps (More); typing filters them, and a
/// picked chip is written into the line.
class TopicStep extends StatefulWidget {
  const TopicStep({
    required this.onBack,
    required this.onNext,
    required this.progress,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// 0..100.
  final double progress;

  @override
  State<TopicStep> createState() => _TopicStepState();
}

class _TopicStepState extends State<TopicStep> {
  late final CreateReasonBloc _bloc = context.read<CreateReasonBloc>();
  late final TextEditingController _line = TextEditingController(
    text: _shown(_bloc.state),
  );

  /// How many of the chip steps are open (0 = the first 15).
  int _step = 0;

  static final List<TextInputFormatter> _formatters = [
    LengthLimitingTextInputFormatter(AppConstant.reasonNameMaxLength),
  ];

  @override
  void dispose() {
    _line.dispose();
    super.dispose();
  }

  /// The line shows the picked chip, else their own words.
  static String _shown(CreateReasonState state) =>
      state.selectedTopicId != null ? (state.chip?.label ?? '') : state.topicText;

  void _follow(CreateReasonState state) {
    final want = _shown(state);
    if (_line.text == want) return;
    _line.value = TextEditingValue(
      text: want,
      selection: TextSelection.collapsed(offset: want.length),
    );
  }

  void _type(String text) => _bloc.add(TopicTypedEvent(text));

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return BlocConsumer<CreateReasonBloc, CreateReasonState>(
      listenWhen: (a, b) =>
          a.topicText != b.topicText || a.selectedTopicId != b.selectedTopicId,
      listener: (context, state) => _follow(state),
      buildWhen: (a, b) =>
          a.topics != b.topics ||
          a.topicsStatus != b.topicsStatus ||
          a.selectedTopicId != b.selectedTopicId ||
          a.topicText != b.topicText,
      builder: (context, state) {
        final q = state.topicText.trim();
        final chip = state.selectedTopicId != null ? state.chip : null;
        final steps = chipSteps(state.topics.length);
        final listed = q.isNotEmpty
            ? [
                for (final t in state.topics)
                  if (topicMatches(t, q)) t,
              ]
            : state.topics.take(steps[_step.clamp(0, steps.length - 1)]).toList();
        final picked = chip != null && !listed.any((t) => t.id == chip.id)
            ? chip
            : null;
        final shown = <GoalTopic>[?picked, ...listed];
        return OnboardingScreen(
          scrolls: false,
          bloom: const Bloom(),
          children: [
            StepTopBar(
              progress: widget.progress / 100,
              onBack: widget.onBack,
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: OnboardingInApp.of(context) ? 12.h : 34.h),
            const Act2BadgeView(Act2Badge.target),
            StepTitle(marked(strings.create_reason_area_title)),
            SizedBox(height: 22.h),
            _SearchField(
              controller: _line,
              formatters: _formatters,
              hint: strings.create_reason_topic_semantics,
              clearLabel: strings.create_reason_topic_clear,
              onChanged: _type,
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: state.topics.isEmpty
                  ? switch (state.topicsStatus) {
                      LoadStatus.failed => StepMessage(
                        text: strings.common_list_error,
                        actionLabel: strings.common_try_again,
                        onAction: () => _bloc.add(const RefreshTopicsEvent()),
                      ),
                      LoadStatus.loaded => StepMessage(
                        text: strings.common_list_empty,
                      ),
                      LoadStatus.loading => const SizedBox.shrink(),
                    }
                  : SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: REdgeInsets.only(bottom: 24),
                      child: SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: _chipGap.w,
                          runSpacing: _chipGap.h,
                          children: [
                            for (final t in shown)
                              AnswerChip(
                                t.label,
                                on: chip?.id == t.id,
                                onTap: () => _bloc.add(
                                  TopicPickedEvent(chip?.id == t.id ? null : t.id),
                                ),
                              ),
                            if (q.isEmpty && _step < steps.length - 1)
                              AnswerChip(
                                strings.create_reason_topic_more,
                                accent: true,
                                onTap: () => setState(() => _step++),
                              ),
                          ],
                        ),
                      ),
                    ),
            ),
            SizedBox(height: 6.h),
            PillButton(
              label: strings.common_continue,
              enabled: state.answer.ready,
              onPressed: widget.onNext,
            ),
          ],
        );
      },
    );
  }
}

/// The search line on its card: a magnifier, the text, and a small clear button once
/// there is something.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.formatters,
    required this.hint,
    required this.clearLabel,
    required this.onChanged,
  });

  final TextEditingController controller;
  final List<TextInputFormatter> formatters;
  final String hint;
  final String clearLabel;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final style = appTheme(context).textTheme.bodyLarge!
        .copyWith(
          fontSize: 17.spMin,
          fontWeight: Dimension.textMedium,
          color: AppColor.white,
        )
        .inter;
    return OnboardingCard(
      padding: REdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        // The card's 1 pt edge is inside the 52.
        height: (_fieldHeight - 2).h,
        child: Row(
          spacing: 10.w,
          children: [
            AppSvgIcon(
              Assets.icons.page.search,
              size: 17.r,
              color: AppColor.textSecondary,
            ),
            Expanded(
              child: Semantics(
                label: hint,
                child: TextField(
                  controller: controller,
                  onChanged: (v) =>
                      onChanged(v.replaceAll(RegExp(r'[\r\n]+'), ' ')),
                  inputFormatters: formatters,
                  autocorrect: false,
                  textCapitalization: TextCapitalization.sentences,
                  style: style,
                  cursorColor: AppColor.primary,
                  keyboardAppearance: Brightness.dark,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  decoration: InputDecoration.collapsed(
                    hintText: hint,
                    hintStyle: style.copyWith(color: AppColor.textTertiary),
                  ),
                ),
              ),
            ),
            ListenableBuilder(
              listenable: controller,
              builder: (context, _) => controller.text.isEmpty
                  ? const SizedBox.shrink()
                  : Pressable(
                      onTap: () => onChanged(''),
                      semanticLabel: clearLabel,
                      child: Container(
                        width: 22.r,
                        height: 22.r,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColor.clearButton,
                          shape: BoxShape.circle,
                        ),
                        child: AppSvgIcon(
                          Assets.icons.voice.close,
                          size: 10.r,
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
