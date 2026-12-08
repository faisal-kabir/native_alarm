import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/back_chevron.dart';
import '../../../../core/widgets/hinted_scroll_view.dart';
import '../../../../core/widgets/pressable.dart';
import '../../../../main.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../domain/entities/goal_update.dart';
import '../../domain/entities/journey_day.dart';
import '../bloc/goal_updates_bloc.dart';
import '../bloc/goal_updates_event.dart';
import '../bloc/goal_updates_state.dart';
import '../widgets/feeling_widgets.dart';
import '../widgets/journey_dates.dart';
import '../widgets/journey_section.dart';
import '../widgets/update_sheet.dart';

/// "Your Journey": one goal's updates, newest first, in their own words. Each day's
/// date once (Today and Yesterday by name), that day's updates under it, a hairline
/// between days. Tapping an update edits or deletes it; "+" adds one.
class JourneyPage extends StatelessWidget {
  const JourneyPage({super.key, required this.reason});

  final Reason reason;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          instance<GoalUpdatesBloc>(param1: reason.id)
            ..add(const GoalUpdatesStartedEvent()),
      child: _JourneyView(reason: reason),
    );
  }
}

class _JourneyView extends StatelessWidget {
  const _JourneyView({required this.reason});

  final Reason reason;

  Future<void> _edit(BuildContext context, GoalUpdate u) async {
    final bloc = context.read<GoalUpdatesBloc>();
    HapticFeedback.selectionClick();
    final result = await showUpdateSheet(
      context,
      goalName: reason.name,
      feelings: bloc.state.feelings,
      editing: u,
      date: updateDate(u.createdAt),
    );
    if (result == null) return;
    if (result.delete) {
      bloc.add(GoalUpdateDeletedEvent(u.id));
    } else {
      bloc.add(GoalUpdateEditedEvent(u.id, result.draft!));
    }
  }

  void _snack(BuildContext context, String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final theme = appTheme(context).textTheme;
    return MultiBlocListener(
      listeners: [
        BlocListener<GoalUpdatesBloc, GoalUpdatesState>(
          listenWhen: (a, b) => a.saveFailures != b.saveFailures,
          listener: (context, _) =>
              _snack(context, strings.journey_save_failed),
        ),
        BlocListener<GoalUpdatesBloc, GoalUpdatesState>(
          listenWhen: (a, b) => a.deleteFailures != b.deleteFailures,
          listener: (context, _) =>
              _snack(context, strings.journey_delete_failed),
        ),
      ],
      child: Scaffold(
        body: Column(
          children: [
            SafeArea(
              bottom: false,
              child: SizedBox(
                height: 50.h,
                child: Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Pressable(
                            onTap: () => context.pop(),
                            semanticLabel: strings.common_back,
                            child: SizedBox(
                              height: 44.h,
                              child: Padding(
                                padding: REdgeInsets.symmetric(horizontal: 8),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    BackChevron(
                                      size: 21.r,
                                      color: AppColor.primary,
                                    ),
                                    SizedBox(width: 3.w),
                                    Flexible(
                                      child: Text(
                                        reason.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.bodyLarge!.copyWith(
                                          fontSize: 17.spMin,
                                          letterSpacing: 0,
                                          color: AppColor.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Pressable(
                        onTap: () => addGoalUpdateFlow(context, reason),
                        semanticLabel: strings.journey_add_update,
                        child: SizedBox.square(
                          dimension: 44.r,
                          child: Icon(
                            Icons.add_rounded,
                            size: 26.r,
                            color: AppColor.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: HintedScrollView(
                padding: REdgeInsets.fromLTRB(24, 10, 24, 40),
                child: BlocBuilder<GoalUpdatesBloc, GoalUpdatesState>(
                  builder: (context, state) => _Body(
                    reason: reason,
                    state: state,
                    onEdit: (u) => _edit(context, u),
                    onAdd: () => addGoalUpdateFlow(context, reason),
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

class _Body extends StatelessWidget {
  const _Body({
    required this.reason,
    required this.state,
    required this.onEdit,
    required this.onAdd,
  });

  final Reason reason;
  final GoalUpdatesState state;
  final ValueChanged<GoalUpdate> onEdit;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final theme = appTheme(context).textTheme;
    final days = groupByDay(state.updates);
    final began = reason.createdAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(strings.journey_title, style: theme.headlineLarge),
        ),
        if (state.loaded && state.updates.isEmpty)
          Padding(
            padding: REdgeInsets.only(top: 56),
            child: Column(
              children: [
                Text(
                  strings.journey_empty_question,
                  textAlign: TextAlign.center,
                  style: theme.bodyLarge!.copyWith(
                    fontSize: 17.spMin,
                    height: 1.45,
                    letterSpacing: 0,
                    color: AppColor.textSecondary,
                  ),
                ),
                SizedBox(height: 20.h),
                Pressable(
                  onTap: onAdd,
                  pressedScale: 0.97,
                  semanticLabel: strings.journey_first_update,
                  child: Container(
                    padding: REdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: ExcludeSemantics(
                      child: Text(
                        strings.journey_first_update,
                        style: theme.bodyLarge!.copyWith(
                          fontSize: 17.spMin,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0,
                          color: AppColor.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        Padding(
          padding: REdgeInsets.only(top: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, d) in days.indexed)
                _Day(
                  day: d,
                  first: i == 0,
                  state: state,
                  label: dayLabel(strings, d.day),
                  onEdit: onEdit,
                ),
            ],
          ),
        ),
        if (state.updates.isNotEmpty && began != null)
          Container(
            margin: REdgeInsets.only(top: 4),
            padding: REdgeInsets.only(top: 22),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColor.divider, width: 0.5),
              ),
            ),
            child: Text(
              strings.journey_began(updateDate(began, withYear: true)),
              style: theme.bodyMedium!.copyWith(
                fontSize: 15.spMin,
                letterSpacing: 0,
                color: AppColor.textTertiary,
              ),
            ),
          ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.first,
    required this.state,
    required this.label,
    required this.onEdit,
  });

  final JourneyDay day;
  final bool first;
  final GoalUpdatesState state;
  final String label;
  final ValueChanged<GoalUpdate> onEdit;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final theme = appTheme(context).textTheme;
    return Container(
      padding: REdgeInsets.symmetric(vertical: 18),
      decoration: first
          ? null
          : const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColor.divider, width: 0.5),
              ),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              label,
              style: theme.bodyMedium!.copyWith(
                fontSize: 13.spMin,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: AppColor.textTertiary,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          for (final u in day.items)
            Pressable(
              onTap: () => onEdit(u),
              semanticLabel: strings.journey_item_semantics(label, u.text),
              child: ExcludeSemantics(
                child: Padding(
                  padding: REdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        u.text,
                        style: theme.bodyLarge!.copyWith(
                          fontSize: 17.spMin,
                          height: 1.4,
                          letterSpacing: -0.2,
                          color: AppColor.textColor,
                        ),
                      ),
                      if (state.feeling(u.feelingId) case final f?)
                        Padding(
                          padding: REdgeInsets.only(top: 6),
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: FeelingTag(f),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
