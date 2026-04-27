import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/common/extensions/context_extensions.dart';

class EmptyColumnWidget extends StatelessWidget {
  const EmptyColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textExt;
    final colors = context.colorExt;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_rounded,
            size: 32,
            color: colors.accentColor.withOpacity(0.4),
          ),
          const SizedBox(height: 8),
          Text(
            'Перетащите задачу сюда',
            style: textTheme.interRegular13.copyWith(
              color: textTheme.interRegular13.color?.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }
}