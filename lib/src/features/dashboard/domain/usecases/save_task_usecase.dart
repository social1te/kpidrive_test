import 'package:kpidrive_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';

class SaveTaskPositionUseCase {
  final DashboardRepository _repository;

  SaveTaskPositionUseCase(this._repository);

  Future<void> call({
    required int taskId,
    required int folderId,
    required int order,
  }) async {
    await _repository.saveTaskPosition(
      taskId: taskId,
      folderId: folderId,
      order: order,
    );
  }
}