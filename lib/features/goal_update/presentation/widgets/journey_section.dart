import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/add_card.dart';
import '../../../../core/widgets/pressable.dart';
import '../../../../main.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../domain/entities/goal_update.dart';
import '../bloc/goal_updates_bloc.dart';
import '../bloc/goal_updates_event.dart';
import '../bloc/goal_updates_state.dart';
import 'feeling_widgets.dart';
import 'journey_dates.dart';
import 'update_sheet.dart';

/// Adds an update to [reason]'s journey through the update sheet (what [JourneySection]
/// and the history page's "+" share).
Future<void> addGoalUpdateFlow(BuildContext context, Reason reason) async {
  final bloc = context.read<GoalUpdatesBloc>();
  HapticFeedback.selectionClick();
  final result = await showUpdateSheet(
    context,
    goalName: reason.name,
    feelings: bloc.state.feelings,
  );
  final draft = result?.draft;
  if (draft != null) bloc.add(GoalUpdateAddedEvent(draft));
}

/// "Your Journey" on a goal's screen: the first-update card, or the latest update with
/// "Add update" under it and "View history" beside the title.
class JourneySection extends StatelessWidget {
  const JourneySection({super.key, required this.reason});

  final Reason reason;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return BlocBuilder<GoalUpdatesBloc, GoalUpdatesState>(
      builder: (context, state) {
        final latest = state.updates.isEmpty ? null : state.updates.first;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: REdgeInsets.fromLTRB(2, 24, 2, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        strings.journey_title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: appTheme(context).textTheme.headlineSmall!
                            .copyWith(
                              fontSize: 20.spMin,
                              height: 23.5 / 20,
                              letterSpacing: -0.3,
                            ),
                      ),
                    ),
                  ),
                  if (latest != null)
                    _TextLink(
                      label: strings.journey_view_history,
                      onTap: () =>
                          context.push(RouteNames.journeyPath, extra: reason),
                    ),
                ],
              ),
            ),
            if (latest == null)
              AddCard.row(
                label: strings.journey_first_update,
                accent: true,
                onTap: () => addGoalUpdateFlow(context, reason),
              )
            else ...[
              _Latest(
                update: latest,
                state: state,
                onTap: () =>
                    context.push(RouteNames.journeyPath, extra: reason),
              ),
              Padding(
                padding: REdgeInsets.only(top: 4),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _TextLink(
                    label: strings.journey_add_update,
                    accent: true,
                    plus: true,
                    onTap: () => addGoalUpdateFlow(context, reason),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _TextLink extends StatelessWidget {
  const _TextLink({
    required this.label,
    required this.onTap,
    this.accent = false,
    this.plus = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool accent;
  final bool plus;

  @override
  Widget build(BuildContext context) {
    final color = accent ? AppColor.primary : AppColor.textSecondary;
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: 44.h),
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 2),
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (plus) ...[
                  Icon(Icons.add_rounded, size: 18.r, color: color),
                  SizedBox(width: 4.w),
                ],
                Text(
                  label,
                  style: appTheme(context).textTheme.bodyLarge!.copyWith(
                    fontSize: (accent ? 17 : 15).spMin,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                    color: color,
                  ),
                ),
                if (!accent) ...[
                  SizedBox(width: 2.w),
                  Icon(Icons.chevron_right_rounded, size: 18.r, color: color),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The latest update in their words: a date line, the words (three lines at most) and
/// its feeling.
class _Latest extends StatelessWidget {
  const _Latest({
    required this.update,
    required this.state,
    required this.onTap,
  });

  final GoalUpdate update;
  final GoalUpdatesState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final theme = appTheme(context).textTheme;
    final feeling = state.feeling(update.feelingId);
    final date = updateDate(update.createdAt);
    return Pressable(
      onTap: onTap,
      pressedScale: 0.985,
      semanticLabel: '${strings.journey_latest(date)}: ${update.text}',
      child: Container(
        width: double.infinity,
        padding: REdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.journey_latest(date),
                style: theme.bodyMedium!.copyWith(
                  fontSize: 15.spMin,
                  letterSpacing: 0,
                  color: AppColor.textSecondary,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                update.text,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.bodyLarge!.copyWith(
                  fontSize: 17.spMin,
                  height: 1.4,
                  letterSpacing: -0.2,
                  color: AppColor.textColor,
                ),
              ),
              if (feeling != null) ...[
                SizedBox(height: 10.h),
                FeelingTag(feeling),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
