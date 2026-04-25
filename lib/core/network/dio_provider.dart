import 'package:dio/dio.dart';
import 'package:kpidrive_test/core/network/interceptors/dio_logger.dart';
import 'package:kpidrive_test/core/network/interceptors/error_interceptor.dart';
import 'package:kpidrive_test/src/common/utils/dotenv_util.dart';

Dio dioProvider() {
  final dio = Dio();

  dio.options.baseUrl = Env.get('BASE_URL');
  dio.options.connectTimeout = const Duration(seconds: 15);
  dio.options.receiveTimeout = const Duration(seconds: 15);

  dio.options.headers['Authorization'] = 'Bearer 5c3964b8e3ee4755f2cc0febb851e2f8';

  dio.interceptors.clear();
  dio.interceptors.addAll(createLoggingInterceptors());
  dio.interceptors.add(ErrorInterceptor());

  return dio;
}
