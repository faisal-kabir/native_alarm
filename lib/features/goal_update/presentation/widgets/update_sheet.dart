import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/speech/dictation_controller.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/app_alert.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../main.dart';
import '../../../onboarding/presentation/widgets/write_line.dart';
import '../../domain/entities/feeling.dart';
import '../../domain/entities/goal_update.dart';
import 'feeling_widgets.dart';

/// What [showUpdateSheet] closes with: the words to keep, or a delete.
class UpdateSheetResult {
  final GoalUpdateDraft? draft;
  final bool delete;

  const UpdateSheetResult.save(GoalUpdateDraft this.draft) : delete = false;
  const UpdateSheetResult.remove() : draft = null, delete = true;
}

/// Add (or edit, when [editing] is given) a goal update: one question, one field, one
/// button; how it felt is optional. Editing also offers "Delete update" (asks first).
/// Null when it was dismissed.
Future<UpdateSheetResult?> showUpdateSheet(
  BuildContext context, {
  required String goalName,
  required List<Feeling> feelings,
  GoalUpdate? editing,
  String? date,
}) => showAppSheet<UpdateSheetResult>(
  context,
  builder: (_) => _UpdateSheet(
    goalName: goalName,
    feelings: feelings,
    editing: editing,
    date: date,
  ),
);

class _UpdateSheet extends StatefulWidget {
  const _UpdateSheet({
    required this.goalName,
    required this.feelings,
    required this.editing,
    required this.date,
  });

  final String goalName;
  final List<Feeling> feelings;
  final GoalUpdate? editing;
  final String? date;

  @override
  State<_UpdateSheet> createState() => _UpdateSheetState();
}

class _UpdateSheetState extends State<_UpdateSheet> {
  late final TextEditingController _text = TextEditingController(
    text: widget.editing?.text ?? '',
  )..addListener(_changed);
  final DictationController _dictation = instance<DictationController>();
  late int? _feeling = widget.editing?.feelingId;
  final FocusNode _focus = FocusNode();
  Timer? _focusSoon;

  @override
  void initState() {
    super.initState();
    _dictation.addListener(_changed);
    // Ready to type as the sheet arrives, the cursor at the end.
    _focusSoon = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      _focus.requestFocus();
      _text.selection = TextSelection.collapsed(offset: _text.text.length);
    });
  }

  @override
  void dispose() {
    _focusSoon?.cancel();
    _focus.dispose();
    if (_dictation.listening) _dictation.cancel();
    _dictation
      ..removeListener(_changed)
      ..dispose();
    _text.dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  void _listen() {
    HapticFeedback.lightImpact().ignore();
    _dictation
      ..onFinished = (said) {
        final prev = _text.text.trim();
        final text = prev.isEmpty ? said : '$prev $said';
        _text.value = TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        );
      }
      ..start().ignore();
  }

  bool get _ready =>
      _clean.isNotEmpty && _dirty && !_dictation.listening;

  void _save() {
    if (!_ready) return;
    AppSheetScope.of(
      context,
    ).close(UpdateSheetResult.save(GoalUpdateDraft(_clean, _feeling)));
  }

  String get _clean {
    final t = _text.text.trim();
    return t.length > GoalUpdate.maxLength
        ? t.substring(0, GoalUpdate.maxLength)
        : t;
  }

  bool get _dirty {
    final editing = widget.editing;
    return editing == null
        ? _clean.isNotEmpty
        : _clean != editing.text || _feeling != editing.feelingId;
  }

  Future<void> _remove() async {
    final strings = appLanguage(context);
    final scope = AppSheetScope.of(context);
    final delete = await showAppAlert<bool>(
      context,
      title: strings.update_delete_title,
      message: strings.update_delete_message,
      actions: [
        AppAlertAction(label: strings.common_cancel, value: false),
        AppAlertAction(
          label: strings.common_delete,
          value: true,
          destructive: true,
        ),
      ],
    );
    if (delete ?? false) scope.close(const UpdateSheetResult.remove());
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final editing = widget.editing;
    return AppSheet(
      title: editing != null
          ? strings.update_sheet_edit
          : strings.update_sheet_new,
      subtitle: editing != null && widget.date != null
          ? '${widget.goalName} · ${widget.date}'
          : widget.goalName,
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PillButton(
            enabled: _ready,
            label: strings.update_save,
            onPressed: _save,
          ),
          if (editing != null)
            Padding(
              padding: REdgeInsets.only(top: 2),
              child: PillButton(
                enabled: true,
                danger: true,
                label: strings.update_delete,
                onPressed: _remove,
              ),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WriteLine(
            controller: _text,
            focusNode: _focus,
            topGap: 12,
            lineHeight: 28,
            label: editing != null
                ? strings.update_sheet_edit
                : strings.update_sheet_new,
            placeholder: strings.update_hint,
            dictation: _dictation,
            onMic: _listen,
            onSubmitted: _save,
          ),
          if (widget.feelings.isNotEmpty) ...[
            SizedBox(height: 28.h),
            Text(
              strings.update_feel,
              style: appTheme(context).textTheme.bodyLarge!.copyWith(
                fontSize: 15.spMin,
                letterSpacing: 0,
                color: AppColor.textSecondary,
              ),
            ),
            SizedBox(height: 10.h),
            FeelingPicker(
              feelings: widget.feelings,
              value: _feeling,
              onChanged: (id) => setState(() => _feeling = id),
            ),
          ],
        ],
      ),
    );
  }
}
