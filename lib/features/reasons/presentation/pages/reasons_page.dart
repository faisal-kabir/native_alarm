import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/widgets/add_card.dart';
import '../../../../core/widgets/app_alert.dart';
import '../../../../core/widgets/rise_in.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/slot_meter.dart';
import '../../../../main.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/reason.dart';
import '../bloc/reasons_bloc.dart';
import '../bloc/reasons_event.dart';
import '../bloc/reasons_state.dart';
import '../widgets/reason_emblem.dart';
import '../widgets/reason_row.dart';

/// The "Goals" tab of the Dashboard: "My Goals", how many of the goal places are in
/// use, every goal (those whose alarm is on first, then those whose alarm is off,
/// then the rest, each in the order made) and the add card, always there.
class ReasonsPage extends StatelessWidget {
  const ReasonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
          instance<ReasonsBloc>()..add(const LoadReasonsEvent()),
      child: const _ReasonsView(),
    );
  }
}

class _ReasonsView extends StatefulWidget {
  const _ReasonsView();

  @override
  State<_ReasonsView> createState() => _ReasonsViewState();
}

class _ReasonsViewState extends State<_ReasonsView>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  // Keeps the page (and its BLoC) alive while another Dashboard tab is shown.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back in the front (maybe online again, maybe changed elsewhere): update the
    // saved copy in the background.
    if (state == AppLifecycleState.resumed) {
      context.read<ReasonsBloc>().add(const RefreshReasonsEvent());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Ids in the list as first loaded, plus every one shown since.
  Set<int>? _known;

  /// Reasons added after the first load (a just-created one) that have not risen in
  /// yet. They wait, invisible but holding their place, until this screen is on top
  /// again (the ready screen is popped), then rise in once.
  final Set<int> _fresh = {};

  void _track(List<Reason> reasons) {
    final known = _known;
    if (known == null) {
      _known = {for (final r in reasons) r.id};
      return;
    }
    for (final r in reasons) {
      if (known.add(r.id)) _fresh.add(r.id);
    }
  }

  /// The meter's explanation.
  void _guide() {
    final strings = appLanguage(context);
    showAppAlert<void>(
      context,
      title: strings.reasons_guide_title,
      message: strings.reasons_guide_message(
        AppConstant.maxReasonCount,
        AppConstant.maxAlarmCount,
      ),
      actions: [AppAlertAction(label: strings.common_got_it, value: null)],
    );
  }

  /// "New Goal": the Create Goal flow while a place is free; with every place
  /// taken, how to free one.
  void _create(int count) {
    if (count < AppConstant.maxReasonCount) {
      context.push(RouteNames.createReasonPath);
      return;
    }
    final strings = appLanguage(context);
    showAppAlert<void>(
      context,
      title: strings.reasons_full_title(AppConstant.maxReasonCount),
      message: strings.reasons_full_message,
      actions: [AppAlertAction(label: strings.common_got_it, value: null)],
    );
  }

  /// Alarm on first, then alarm off, then no alarm; the made order within each.
  static List<Reason> _ordered(List<Reason> reasons, Map<int, bool> alarmOn) {
    int rank(Reason r) => switch (alarmOn[r.id]) {
      true => 0,
      false => 1,
      null => 2,
    };
    final order = [for (var i = 0; i < reasons.length; i++) i]
      ..sort((a, b) {
        final byRank = rank(reasons[a]) - rank(reasons[b]);
        return byRank != 0 ? byRank : a - b;
      });
    return [for (final i in order) reasons[i]];
  }

  Widget _row(Reason reason, bool? alarmOn, bool onTop) {
    final row = ReasonRow(
      reason: reason,
      badge: switch (alarmOn) {
        null => ReasonAlarmBadge.none,
        true => ReasonAlarmBadge.on,
        false => ReasonAlarmBadge.off,
      },
      onTap: () => context.push(RouteNames.reasonDetailPath, extra: reason),
    );
    if (!_fresh.contains(reason.id)) {
      return RiseIn(key: ValueKey(reason.id), enabled: false, child: row);
    }
    if (!onTop) return Opacity(opacity: 0, child: row);
    // First build on top: start the rise; later builds keep the same element.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _fresh.remove(reason.id),
    );
    return RiseIn(
      key: ValueKey(reason.id),
      delay: const Duration(milliseconds: 250),
      dy: 14,
      child: row,
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final strings = appLanguage(context);
    // Rebuilds when another route covers or uncovers the dashboard.
    final onTop = ModalRoute.of(context)?.isCurrent ?? true;
    return SafeArea(
      bottom: false,
      child: BlocBuilder<ReasonsBloc, ReasonsState>(
        builder: (context, state) {
          final loaded = state is ReasonsLoaded ? state : null;
          final reasons = loaded == null
              ? const <Reason>[]
              : _ordered(loaded.reasons, loaded.alarmOn);
          if (loaded != null) _track(reasons);
          return ListView(
            // Bottom padding lets the last row scroll clear of the tab bar.
            padding: REdgeInsets.fromLTRB(24, 14, 24, 100),
            children: [
              SizedBox(
                height: 40.8.h,
                child: Text(
                  strings.reasons_title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: appTheme(context).textTheme.headlineLarge!.screenTitle,
                ),
              ),
              Padding(
                padding: REdgeInsets.only(top: 24, bottom: 10),
                child: SectionHeader(
                  title: strings.reasons_all_goals,
                  trailing: SlotMeter(
                    used: reasons.length,
                    total: AppConstant.maxReasonCount,
                    semanticLabel: strings.reasons_slot_meter_semantics(
                      AppConstant.maxReasonCount,
                    ),
                    onTap: _guide,
                  ),
                ),
              ),
              for (final reason in reasons) ...[
                _row(reason, loaded?.alarmOn[reason.id], onTop),
                SizedBox(height: 10.h),
              ],
              if (loaded != null)
                AddCard(
                  first: reasons.isEmpty,
                  title: strings.reasons_add_first_title,
                  subtitle: strings.reasons_add_first_subtitle,
                  label: strings.reasons_add_label,
                  onTap: () => _create(reasons.length),
                ),
            ],
          );
        },
      ),
    );
  }
}
