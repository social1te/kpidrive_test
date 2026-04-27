import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:kpidrive_test/di/modules/dashboard_module.dart';

import '../core/network/dio_provider.dart';

final getIt = GetIt.instance;

Future<void> initDi() async {
  getIt.registerLazySingleton<Dio>(() => dioProvider());

  dashboardModule(getIt);
}
