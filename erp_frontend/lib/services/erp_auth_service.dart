import 'package:dio/dio.dart';

class ErpUser {
  const ErpUser({
    required this.id,
    required this.email,
    required this.collegeId,
    required this.fullName,
    required this.role,
  });

  final String id;
  final String email;
  final String collegeId;
  final String fullName;
  final String role;

  factory ErpUser.fromJson(Map<String, dynamic> json) => ErpUser(
        id: json['id'] as String,
        email: json['email'] as String,
        collegeId: json['college_id'] as String,
        fullName: json['full_name'] as String,
        role: json['role'] as String,
      );
}

class ErpDemoAccount {
  const ErpDemoAccount(
      this.email, this.collegeId, this.password, this.name, this.role);
  final String email;
  final String collegeId;
  final String password;
  final String name;
  final String role;
}

class ErpAuthService {
  ErpAuthService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: const String.fromEnvironment(
              'API_BASE_URL',
              defaultValue: 'http://localhost:8000/api/v1',
            ),
            connectTimeout: const Duration(seconds: 8),
            receiveTimeout: const Duration(seconds: 12),
          ),
        );

  final Dio _dio;

  static const demoAccounts = [
    ErpDemoAccount('principal.demo@sdtnx.com', 'PRI0001', 'Principal@123',
        'Dr. Demo Principal', 'principal'),
    ErpDemoAccount('chairman.demo@sdtnx.com', 'CHR0001', 'Chairman@123',
        'Demo Chairman', 'chairman'),
    ErpDemoAccount('admin.demo@sdtnx.com', 'ADM1001', 'Admin@123',
        'Demo System Admin', 'admin'),
    ErpDemoAccount('faculty.demo@sdtnx.com', 'FAC2001', 'Faculty@123',
        'Dr. Demo Faculty', 'faculty'),
  ];

  Future<ErpUser> login({
    required String identifier,
    required String password,
    required String role,
    required bool useDemoMode,
  }) async {
    if (useDemoMode) {
      final ident = identifier.trim().toLowerCase();
      final match = demoAccounts.where(
        (a) =>
            (a.email.toLowerCase() == ident ||
                a.collegeId.toLowerCase() == ident) &&
            a.password == password &&
            a.role == role,
      );
      if (match.isEmpty) {
        throw Exception('Invalid ERP demo credentials for role "$role".');
      }
      final acc = match.first;
      return ErpUser(
        id: 'demo-${acc.collegeId}',
        email: acc.email,
        collegeId: acc.collegeId,
        fullName: acc.name,
        role: acc.role,
      );
    }

    try {
      final res = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'identifier': identifier.trim(),
          'password': password,
          'role': role,
        },
      );
      final data = res.data!;
      _dio.options.headers['Authorization'] = 'Bearer ${data['access_token']}';
      return ErpUser.fromJson(data['user'] as Map<String, dynamic>);
    } on DioException catch (e) {
      final msg = e.response?.data is Map<String, dynamic>
          ? (e.response!.data['detail'] as String? ?? 'Login failed.')
          : 'Cannot reach shared SDTn-X backend. Enable Demo Mode to test offline.';
      throw Exception(msg);
    }
  }
}
