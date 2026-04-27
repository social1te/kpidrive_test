import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/common/extensions/context_extensions.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/models/task_drag_data.dart';

class TaskCardWidget extends StatelessWidget {
  final Task task;
  final int sourceFolderId;

  const TaskCardWidget({
    super.key,
    required this.task,
    required this.sourceFolderId,
  });

  @override
  Widget build(BuildContext context) {
    final text = context.textExt;
    final colors = context.colorExt;

    final cardContent = Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: colors.surfaceColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(task.name, style: text.interSemibold15),
    );

    return Draggable<TaskDragData>(
      data: TaskDragData(task, sourceFolderId),
      feedback: Material(
        color: Colors.transparent,
        child: Transform.rotate(
          angle: 0.04,
          child: Transform.scale(
            scale: 1.05,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: colors.accentColor.withOpacity(0.9),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: colors.accentColor,
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(
                task.name,
                style: text.interSemibold15.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: cardContent),
      child: cardContent,
    );
  }
}