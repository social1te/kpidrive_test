import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetTasksUseCase {
  final DashboardRepository _repository;

  GetTasksUseCase(this._repository);

  Future<List<Task>> call() async {
    return await _repository.getTasks();
  }
}