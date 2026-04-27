import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';

class ColumnData {
  final int folderId;
  final String name;
  final List<Task> tasks;

  const ColumnData({
    required this.folderId,
    required this.name,
    required this.tasks,
  });

  ColumnData copyWith({int? folderId, String? name, List<Task>? tasks}) {
    return ColumnData(
      folderId: folderId ?? this.folderId,
      name: name ?? this.name,
      tasks: tasks ?? this.tasks,
    );
  }
}
