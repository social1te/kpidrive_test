import '../models/task.dart';

abstract class DashboardRepository {
  Future<List<Task>> getTasks();

  Future<void> saveTaskPosition({
    required int taskId,
    required int folderId,
    required int order,
  });
}