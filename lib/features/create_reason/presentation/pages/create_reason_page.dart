import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../main.dart';
import '../bloc/create_reason_bloc.dart';
import '../bloc/create_reason_event.dart';
import '../bloc/create_reason_state.dart';
import '../../../onboarding/presentation/widgets/goal_steps.dart';
import '../../../onboarding/presentation/widgets/onboarding_screen.dart';
import '../widgets/topic_step.dart';
import 'reason_ready_page.dart';

/// The mother page of the Create Goal flow. It owns the top progress bar, the
/// "Continue" button and a PageView whose pages are the steps, in order; every step's
/// data lives in [CreateReasonBloc], which saves the reason after the last step.
///
/// To add a step: build its page widget, append it to [_steps], raise
/// `AppConstant.createReasonStepCount`, name its index in `CreateReasonState` and give
/// `CreateReasonState.canContinue` a case.
///
/// [returnReason]: opened by another flow that needs a Reason (the alarm editor's
/// "New Reason"): once saved, the ready screen offers one "Use with alarm", and this
/// page pops with the [Reason] if it was used (with nothing if the ready screen was
/// left). Push it with `extra: CreateReasonPage.returnReasonExtra`.
class CreateReasonPage extends StatelessWidget {
  const CreateReasonPage({super.key, this.returnReason = false});

  final bool returnReason;

  /// The route's `extra` that asks for [returnReason].
  static const String returnReasonExtra = 'returnReason';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => instance<CreateReasonBloc>()
        ..add(const LoadTopicsEvent())
        ..add(const LoadVoicesEvent())
        ..add(const LoadSoundTypesEvent()),
      child: _CreateReasonView(returnReason: returnReason),
    );
  }
}

class _CreateReasonView extends StatefulWidget {
  const _CreateReasonView({required this.returnReason});

  final bool returnReason;

  @override
  State<_CreateReasonView> createState() => _CreateReasonViewState();
}

class _CreateReasonViewState extends State<_CreateReasonView> {
  final PageController _pages = PageController();

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  /// The reason is saved: the ready screen takes this page's place, so back from it
  /// lands on the reasons list, not on a finished form. A flow that asked for the
  /// Reason opens it on top and leaves with it as the ready screen does (both go
  /// together, so the finished form is never seen again).
  Future<void> _openReady(BuildContext context, CreateReasonState state) async {
    final reason = state.createdReason;
    if (reason == null) return;
    if (!widget.returnReason) {
      context.pushReplacement(RouteNames.reasonReadyPath, extra: reason);
      return;
    }
    final used = await context.push<bool>(
      '${RouteNames.reasonReadyPath}?${ReasonReadyPage.forAlarmQuery}',
      extra: reason,
    );
    if (context.mounted) context.pop(used == true ? reason : null);
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final bloc = context.read<CreateReasonBloc>();
    return BlocConsumer<CreateReasonBloc, CreateReasonState>(
      listenWhen: (a, b) =>
          a.stepIndex != b.stepIndex || a.saveStatus != b.saveStatus,
      listener: (context, state) {
        switch (state.saveStatus) {
          case SaveStatus.saved:
            unawaited(_openReady(context, state));
          case SaveStatus.failed:
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(strings.reason_save_failed)));
          case SaveStatus.idle || SaveStatus.saving:
            _pages.animateToPage(
              state.stepIndex,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
            );
        }
      },
      buildWhen: (a, b) => a.stepIndex != b.stepIndex,
      builder: (context, state) {
        void back() => state.stepIndex == CreateReasonState.topicStep
            ? context.pop()
            : bloc.add(const PreviousStepEvent());
        void next() => bloc.add(const NextStepEvent());
        // The step pages, in order: onboarding's own screens, without its bloom,
        // badges and kickers, so a later goal is made the way the first was.
        const count = AppConstant.createReasonStepCount;
        double at(int step) => (step + 1) / count * 100;
        return PopScope(
          // The system back gesture goes one step back; only the first step closes.
          canPop: state.stepIndex == CreateReasonState.topicStep,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) bloc.add(const PreviousStepEvent());
          },
          child: Scaffold(
            body: OnboardingInApp(
              child: PageView(
                controller: _pages,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  TopicStep(
                    onBack: back,
                    onNext: next,
                    progress: at(CreateReasonState.topicStep),
                  ),
                  GoalWriteStep(
                    why: false,
                    onBack: back,
                    onNext: next,
                    progress: at(CreateReasonState.purposeStep),
                  ),
                  GoalWriteStep(
                    why: true,
                    onBack: back,
                    onNext: next,
                    progress: at(CreateReasonState.matterStep),
                  ),
                  GoalVoiceStep(
                    onBack: back,
                    onNext: () => bloc.add(const CreateReasonSubmittedEvent()),
                    progress: at(CreateReasonState.voiceStep),
                    cta: strings.create_reason_create,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
