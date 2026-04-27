import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/widgets/columns/task_card_widget.dart';

class TaskListWidget extends StatelessWidget {
  final List<Task> tasks;
  final int folderId;

  const TaskListWidget({
    super.key,
    required this.tasks,
    required this.folderId,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: tasks.length,
      itemBuilder: (context, index) => TaskCardWidget(
        task: tasks[index],
        sourceFolderId: folderId,
      ),
    );
  }
}