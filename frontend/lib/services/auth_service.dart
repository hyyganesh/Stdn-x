import 'package:dio/dio.dart';

import '../models/user_model.dart';
import 'api_client.dart';

class AuthResult {
  const AuthResult({required this.accessToken, required this.user});
  final String accessToken;
  final UserModel user;
}

/// Service communicating with FastAPI `/auth/*` endpoints.
class AuthService {
  AuthService(this._client);

  final ApiClient _client;

  Future<AuthResult> login({
    required String identifier,
    required String password,
    required String role,
  }) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'identifier': identifier.trim(),
          'password': password,
          'role': role,
        },
      );
      final data = response.data!;
      final token = data['access_token'] as String;
      _client.setAuthToken(token);
      return AuthResult(
        accessToken: token,
        user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      final detail = e.response?.data is Map<String, dynamic>
          ? (e.response!.data['detail'] as String? ?? 'Authentication failed.')
          : 'Unable to reach SDTn-X server.';
      throw Exception(detail);
    }
  }

  void logout() {
    _client.setAuthToken(null);
  }
}
