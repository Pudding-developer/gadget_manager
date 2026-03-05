import 'package:dio/dio.dart';
import 'package:gadget_manager/core/config/app_config.dart';
import 'package:gadget_manager/core/network/dio_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient({required AppConfig config, required DioInterceptor interceptor}) : dio = Dio() {
    dio.options = BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectionTimeout,
      receiveTimeout: config.receiveTimeout,
      headers: {
        'x-api-key': config.apiKey,
        'Content-Type': 'application/json',
      },
      validateStatus: (status) => status != null && status < 500, // Handle errors in the repository instead of throwing DioException immediately for everything, or default is < 300. 
      // Actually standard is not specifying validateStatus and catching DioException.
    );
    dio.interceptors.add(interceptor);
  }
}
