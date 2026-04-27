import 'package:dio/dio.dart';
import 'package:kpidrive_test/src/features/dashboard/data/dto/response/dashboard_response_dto.dart';
import 'package:kpidrive_test/src/features/dashboard/data/dto/response/save_task_response_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'dashboard_api.g.dart';

@RestApi()
abstract class DashboardApi {
  factory DashboardApi(Dio dio, {String? baseUrl}) = _DashboardApi;

  @POST('indicators/get_mo_indicators')
  Future<DashboardResponseDto> getDashboardData({
    @Body() required FormData formData,
  });

  @POST('/indicators/save_indicator_instance_field')
  Future<SaveTaskResponseDto> saveTaskPosition({
    @Body() required FormData formData,
  });
}