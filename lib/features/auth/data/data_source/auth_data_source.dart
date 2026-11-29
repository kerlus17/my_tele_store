import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/core/utils/app_strings.dart';
import 'package:tele_store/features/auth/data/models/auth_login_response.dart';
import 'package:tele_store/features/auth/data/models/login_request_body.dart';
import 'package:tele_store/features/auth/data/models/sign_up_request.dart';
import 'package:tele_store/features/auth/data/models/sign_up_response.dart';
import 'package:tele_store/features/auth/data/models/user_role_response.dart';

class AuthDataSource {
  const AuthDataSource(this._api);

  final ApiService _api;

  // Login (email or username + password)
  Future<LoginResponse> login({required LoginRequestBody body}) {
    return _api.login(body.email, body.password);
  }

  Future<UserRoleResponse> userRole(String token) async {
    final dio = Dio();
    dio.options.headers['Authorization'] = 'Bearer $token';
    final client = ApiService(dio);
    final response = await client.userRole();
    debugPrint(
      'User Role Response: ${response.userRole}, User ID: ${response.userId}',
    );
    return response;
  }

  Future<SignUpResponse> SignUp({required SignUpRequestBody body}) {
    return _api.signUp(body);
  }

  Future<void> addUserIdToFirebase({required String userId}) async {
    await FirebaseFirestore.instance
        .collection(usersCollection)
        .doc(userId)
        .set({});
  }
}
