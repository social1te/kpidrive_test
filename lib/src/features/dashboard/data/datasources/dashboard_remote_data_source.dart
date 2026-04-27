import 'package:dio/dio.dart';
import 'package:kpidrive_test/src/features/dashboard/data/datasources/api/dashboard_api.dart';
import 'package:kpidrive_test/src/features/dashboard/data/dto/response/dashboard_response_dto.dart';
import 'package:kpidrive_test/src/features/dashboard/data/dto/response/save_task_response_dto.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardResponseDto> getMoIndicators({
    required String periodStart,
    required String periodEnd,
    required String periodKey,
    required String requestedMoId,
    required String behaviourKey,
    required String withResult,
    required String responseFields,
    required String authUserId,
  });

  Future<SaveTaskResponseDto> saveTaskPosition({
    required int indicatorToMoId,
    required int parentId,
    required int order,
    required String periodStart,
    required String periodEnd,
    required String periodKey,
    required String authUserId,
  });
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final DashboardApi _api;

  DashboardRemoteDataSourceImpl(this._api);

  @override
  Future<DashboardResponseDto> getMoIndicators({
    required String periodStart,
    required String periodEnd,
    required String periodKey,
    required String requestedMoId,
    required String behaviourKey,
    required String withResult,
    required String responseFields,
    required String authUserId,
  }) async {
    final formData = FormData.fromMap({
      'period_start': periodStart,
      'period_end': periodEnd,
      'period_key': periodKey,
      'requested_mo_id': requestedMoId,
      'behaviour_key': behaviourKey,
      'with_result': withResult,
      'response_fields': responseFields,
      'auth_user_id': authUserId,
    });

    return await _api.getDashboardData(formData: formData);
  }

  Future<DashboardResponseDto> getMoIndicatorsDefault() {
    return getMoIndicators(
      periodStart: '2026-04-01',
      periodEnd: '2026-04-30',
      periodKey: 'month',
      requestedMoId: '42',
      behaviourKey: 'task,kpi_task',
      withResult: 'false',
      responseFields: 'name,indicator_to_mo_id,parent_id,order',
      authUserId: '40',
    );
  }

  @override
  Future<SaveTaskResponseDto> saveTaskPosition({
    required int indicatorToMoId,
    required int parentId,
    required int order,
    required String periodStart,
    required String periodEnd,
    required String periodKey,
    required String authUserId,
  }) async {
    final formData = FormData();

    formData.fields.addAll([
      MapEntry('period_start', periodStart),
      MapEntry('period_end', periodEnd),
      MapEntry('period_key', periodKey),
      MapEntry('indicator_to_mo_id', indicatorToMoId.toString()),
      MapEntry('field_name', 'parent_id'),
      MapEntry('field_value', parentId.toString()),
      MapEntry('field_name', 'order'),
      MapEntry('field_value', order.toString()),
      MapEntry('auth_user_id', authUserId),
    ]);

    return await _api.saveTaskPosition(formData: formData);
  }
}