import 'package:dio/dio.dart';

class DioClient {
  static final String _baseUrl = "http://jsonplaceholder.typicode.com";

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
      responseType: ResponseType.json,
    ),
  )..interceptors.add(LogInterceptor(responseBody: true));

  static Dio get instance => _dio;
}
