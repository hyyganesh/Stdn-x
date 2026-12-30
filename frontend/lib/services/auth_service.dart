import 'package:dio/dio.dart';

import '../models/user_model.dart';
import 'api_client.dart';

class AuthResult {
  const AuthResult({
    required this.accessToken,
    required this.user,
    this.isDemoMode = false,
  });

  final String accessToken;
  final UserModel user;
  final bool isDemoMode;
}

class DemoCredential {
  const DemoCredential({
    required this.email,
    required this.collegeId,
    required this.password,
    required this.fullName,
    required this.role,
  });

  final String email;
  final String collegeId;
  final String password;
  final String fullName;
  final String role;
}

/// Service communicating with FastAPI `/auth/*` endpoints, with an explicit
/// Development Demo Environment when testing offline without a running server.
class AuthService {
  AuthService(this._client);

  final ApiClient _client;

  static const List<DemoCredential> demoCredentials = [
    DemoCredential(
      email: 'student.demo@sdtnx.com',
      collegeId: '24SDT1001',
      password: 'Student@123',
      fullName: 'Demo Student (CSE)',
      role: 'student',
    ),
    DemoCredential(
      email: 'principal.demo@sdtnx.com',
      collegeId: 'PRI0001',
      password: 'Principal@123',
      fullName: 'Dr. Demo Principal',
      role: 'principal',
    ),
    DemoCredential(
      email: 'chairman.demo@sdtnx.com',
      collegeId: 'CHR0001',
      password: 'Chairman@123',
      fullName: 'Demo Chairman',
      role: 'chairman',
    ),
    DemoCredential(
      email: 'faculty.demo@sdtnx.com',
      collegeId: 'FAC2001',
      password: 'Faculty@123',
      fullName: 'Dr. Demo Faculty',
      role: 'faculty',
    ),
    DemoCredential(
      email: 'admin.demo@sdtnx.com',
      collegeId: 'ADM1001',
      password: 'Admin@123',
      fullName: 'Demo System Admin',
      role: 'admin',
    ),
  ];

  Future<AuthResult> login({
    required String identifier,
    required String password,
    required String role,
    bool useOfflineDemoEnv = false,
  }) async {
    if (useOfflineDemoEnv) {
      return _loginDemoEnvironment(
        identifier: identifier,
        password: password,
        role: role,
      );
    }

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
        isDemoMode: false,
      );
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        final detail =
            e.response!.data['detail'] as String? ?? 'Authentication failed.';
        throw Exception(detail);
      }
      throw Exception(
        'Cannot reach SDTn-X backend (${_client.baseUrl}). '
        'Start the FastAPI server or enable Development Demo Mode below.',
      );
    }
  }

  AuthResult _loginDemoEnvironment({
    required String identifier,
    required String password,
    required String role,
  }) {
    final ident = identifier.trim().toLowerCase();
    final match = demoCredentials.where(
      (c) =>
          (c.email.toLowerCase() == ident ||
              c.collegeId.toLowerCase() == ident) &&
          c.password == password,
    );

    if (match.isEmpty) {
      throw Exception(
        'Invalid demo credentials. Use one of the seeded demo accounts.',
      );
    }
    final acc = match.first;
    if (acc.role != role) {
      throw Exception(
        'Selected role "$role" does not match this account (${acc.role}).',
      );
    }

    return AuthResult(
      accessToken: 'dev-demo-token-${acc.role}',
      isDemoMode: true,
      user: UserModel(
        id: 'demo-${acc.collegeId}',
        email: acc.email,
        collegeId: acc.collegeId,
        fullName: acc.fullName,
        role: acc.role,
      ),
    );
  }

  void logout() {
    _client.setAuthToken(null);
  }
}
