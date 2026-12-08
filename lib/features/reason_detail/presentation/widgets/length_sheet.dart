import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../core/widgets/segmented_control.dart';
import '../../../../main.dart';
import '../../../create_reason/presentation/widgets/reason_choice_items.dart';

/// "How long should it speak?": the lengths as the segmented control ("Short · 30s"),
/// with what the chosen one is for under it. Returns the seconds once they are a change,
/// else null. Nothing is saved here: the goal screen holds it behind its Save bar.
Future<int?> showLengthSheet(BuildContext context, {required int seconds}) =>
    showAppSheet<int>(context, builder: (_) => _LengthSheet(seconds: seconds));

class _LengthSheet extends StatefulWidget {
  const _LengthSheet({required this.seconds});

  final int seconds;

  @override
  State<_LengthSheet> createState() => _LengthSheetState();
}

class _LengthSheetState extends State<_LengthSheet> {
  static const List<int> _lengths = AppConstant.reasonLengthsSeconds;
  late int _seconds = widget.seconds;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final changed = _seconds != widget.seconds;
    final at = _lengths.indexOf(_seconds);
    return AppSheet(
      title: strings.reason_detail_length_sheet,
      footer: PillButton(
        enabled: changed,
        label: changed
            ? strings.reason_detail_use_length(
                reasonLengthName(strings, _seconds),
                _seconds,
              )
            : strings.sheet_no_changes,
        onPressed: () => AppSheetScope.of(context).close(_seconds),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 4.h),
          SegmentedControl(
            value: at < 0 ? 0 : at,
            options: [
              for (final s in _lengths)
                strings.reason_detail_length_value(
                  reasonLengthName(strings, s),
                  s,
                ),
            ],
            label: strings.reason_detail_length,
            onChanged: (i) => setState(() => _seconds = _lengths[i]),
          ),
          Padding(
            padding: REdgeInsets.fromLTRB(2, 12, 2, 0),
            child: Text(
              reasonLengthNote(strings, _seconds),
              style: appTheme(context).textTheme.bodyLarge!
                  .copyWith(
                    fontSize: 15.spMin,
                    height: 19 / 15,
                    letterSpacing: 0,
                    color: AppColor.textSecondary,
                  )
                  .inter,
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
