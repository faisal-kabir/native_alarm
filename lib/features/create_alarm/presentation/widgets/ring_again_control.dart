import 'package:flutter/material.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/dimension.dart';
import '../../../../main.dart';

/// The sentence under "Ring again", in counts rather than clock times (an alarm can
/// ring at a different time each day): [count] white, the rest grey, always one line
/// so nothing below moves. It cross-fades (180 ms) when the choice changes.
class RingAgainCaption extends StatelessWidget {
  const RingAgainCaption({
    super.key,
    required this.value,
    required this.sentence,
    required this.count,
  });

  /// The choice (it keys the cross-fade).
  final int value;

  /// The sentence with a `\u0000` where [count] goes.
  final String sentence;
  final String count;

  @override
  Widget build(BuildContext context) {
    final style = appTheme(context).textTheme.bodyLarge!
        .copyWith(color: AppColor.textSecondary);
    final parts = sentence.split('\u0000');
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topLeft,
        children: [...previous, ?current],
      ),
      child: Text.rich(
        key: ValueKey(value),
        TextSpan(
          style: style,
          children: [
            TextSpan(text: parts.first),
            if (parts.length > 1) ...[
              TextSpan(
                text: count,
                style: const TextStyle(
                  color: AppColor.white,
                  fontWeight: Dimension.textMedium,
                ),
              ),
              TextSpan(text: parts.sublist(1).join()),
            ],
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
