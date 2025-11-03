import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  final baseUrl = "https://test-gym-hub-6140330.tip2.libyanspider.cloud/";

  ApiService(this._dio);

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    var response = await _dio.get('$baseUrl$endPoint');
    return response.data;
  }

  Future<Map<String, dynamic>> post({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    var response = await _dio.post('$baseUrl$endPoint', data: data);
    return response.data;
  }
}
