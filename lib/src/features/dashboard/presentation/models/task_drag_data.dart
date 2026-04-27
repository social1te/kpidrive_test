import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';

class TaskDragData {
  final Task task;
  final int sourceFolderId;

  const TaskDragData(this.task, this.sourceFolderId);
}