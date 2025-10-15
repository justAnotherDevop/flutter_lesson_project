import 'package:dio/dio.dart';

class DioClient {
  static Dio instance({required String baseUrl, Map<String, String>? queryParams}) {
    return Dio(BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      queryParameters: queryParams,
    ));
  }
}