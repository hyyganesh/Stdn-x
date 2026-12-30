import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(ref.watch(apiClientProvider)),
);

class AuthState {
  const AuthState({
    this.user,
    this.token,
    this.isLoading = false,
    this.isDemoMode = false,
    this.error,
  });

  final UserModel? user;
  final String? token;
  final bool isLoading;
  final bool isDemoMode;
  final String? error;

  bool get isAuthenticated => user != null && token != null;
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._authService, this._apiClient) : super(const AuthState());

  final AuthService _authService;
  final ApiClient _apiClient;

  static const _kTokenKey = 'sdtnx_token';
  static const _kUserKey = 'sdtnx_user';
  static const _kDemoKey = 'sdtnx_demo_mode';
  static const _kServerKey = 'sdtnx_server_url';

  Future<void> restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedUrl = prefs.getString(_kServerKey);
      if (savedUrl != null && savedUrl.isNotEmpty) {
        _apiClient.updateBaseUrl(savedUrl);
      }

      final token = prefs.getString(_kTokenKey);
      final userJson = prefs.getString(_kUserKey);
      final isDemo = prefs.getBool(_kDemoKey) ?? false;
      if (token != null && userJson != null) {
        final user = UserModel.fromJson(
          jsonDecode(userJson) as Map<String, dynamic>,
        );
        if (!isDemo) {
          _apiClient.setAuthToken(token);
        }
        state = AuthState(user: user, token: token, isDemoMode: isDemo);
      }
    } catch (_) {
      // Ignore storage errors and start signed out
    }
  }

  Future<void> setServerUrl(String url) async {
    _apiClient.updateBaseUrl(url);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kServerKey, _apiClient.baseUrl);
  }

  Future<bool> login({
    required String identifier,
    required String password,
    required String role,
    bool useOfflineDemoEnv = false,
  }) async {
    state = const AuthState(isLoading: true);
    try {
      final result = await _authService.login(
        identifier: identifier,
        password: password,
        role: role,
        useOfflineDemoEnv: useOfflineDemoEnv,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kTokenKey, result.accessToken);
      await prefs.setBool(_kDemoKey, result.isDemoMode);
      await prefs.setString(
        _kUserKey,
        jsonEncode({
          'id': result.user.id,
          'email': result.user.email,
          'college_id': result.user.collegeId,
          'full_name': result.user.fullName,
          'role': result.user.role,
          'phone': result.user.phone,
          'is_active': result.user.isActive,
          'is_approved': result.user.isApproved,
        }),
      );
      state = AuthState(
        user: result.user,
        token: result.accessToken,
        isDemoMode: result.isDemoMode,
      );
      return true;
    } catch (e) {
      state = AuthState(error: e.toString().replaceFirst('Exception: ', ''));
      return false;
    }
  }

  Future<void> logout() async {
    _authService.logout();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kTokenKey);
    await prefs.remove(_kUserKey);
    await prefs.remove(_kDemoKey);
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    ref.watch(authServiceProvider),
    ref.watch(apiClientProvider),
  ),
);
