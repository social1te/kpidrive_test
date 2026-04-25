import 'package:get_it/get_it.dart';
import 'package:kpidrive_test/src/common/utils/dotenv_util.dart';
import 'package:kpidrive_test/src/features/dashboard/data/datasources/api/dashboard_api.dart';
import 'package:kpidrive_test/src/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:kpidrive_test/src/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/usecases/dashboard_usecase.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/usecases/save_task_usecase.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';

void dashboardModule(GetIt getIt) {
  getIt.registerLazySingleton<DashboardApi>(
        () => DashboardApi(getIt(), baseUrl: Env.get('BASE_URL')),
  );

  getIt.registerLazySingleton<DashboardRemoteDataSource>(
        () => DashboardRemoteDataSourceImpl(getIt()),
  );

  getIt.registerLazySingleton<DashboardRepository>(
        () => DashboardRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<GetTasksUseCase>(
        () => GetTasksUseCase(getIt()),
  );

  getIt.registerLazySingleton<SaveTaskPositionUseCase>(
        () => SaveTaskPositionUseCase(getIt()),
  );

  getIt.registerFactory<DashboardBloc>(
        () => DashboardBloc(
      getTasks: getIt(),
      saveTaskPosition: getIt(),
    ),
  );
}