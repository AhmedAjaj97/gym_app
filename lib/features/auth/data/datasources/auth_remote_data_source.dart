import 'dart:core';

import 'package:dartz/dartz.dart';
import 'package:gym_app/core/utils/api_service.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(Map<String, dynamic> data);
  Future<Map<String, dynamic>> register(Map<String, dynamic> data);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSourceImpl({required this.apiService});
  @override
  Future<Map<String, dynamic>> login(Map<String, dynamic> data) {
    var response = apiService.post(endPoint: '/login', data: data);
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> register(Map<String, dynamic> data) {
    // TODO: implement register
    throw UnimplementedError();
  }
}
