import 'package:dio/dio.dart';

class ApiService {
  final Dio dio;

  ApiService(this.dio, String baseUrl) {
    dio.options.baseUrl = baseUrl;
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return dio.get(path, queryParameters: queryParameters);
  }
}
