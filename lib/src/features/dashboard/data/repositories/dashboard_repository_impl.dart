import 'package:kpidrive_test/src/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';

import '../../domain/models/task.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource _dataSource;

  DashboardRepositoryImpl(this._dataSource);

  @override
  Future<List<Task>> getTasks() async {
    final dto = await _dataSource.getMoIndicators(
      periodStart: '2026-04-01',
      periodEnd: '2026-04-30',
      periodKey: 'month',
      requestedMoId: '42',
      behaviourKey: 'task,kpi_task',
      withResult: 'false',
      responseFields: 'name,indicator_to_mo_id,parent_id,order',
      authUserId: '40',
    );

    if (dto.status != 'OK') {
      throw Exception(dto.messages.error ?? 'Server returned error status');
    }

    return dto.data.rows.map((e) => e.toDomain()).toList();
  }

  @override
  Future<void> saveTaskPosition({
    required int taskId,
    required int folderId,
    required int order,
  }) async {
    try {
      final response = await _dataSource.saveTaskPosition(
        indicatorToMoId: taskId,
        parentId: folderId,
        order: order,
        periodStart: '2026-04-01',
        periodEnd: '2026-04-30',
        periodKey: 'month',
        authUserId: '40',
      );

      if (response.status != 'OK') {
        throw Exception(response.messages.error ?? 'Failed to save task position');
      }
    } catch (e) {
      throw Exception('Ошибка сохранения: $e');
    }
  }
}