import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../services/secure_cache_service.dart';
import '../utils/constants.dart';

/// Authentication state
class AuthState {
  final bool isAuthenticated;
  final String? token;
  final String? userId;
  final bool isLoading;
  final String? error;

  AuthState({
    this.isAuthenticated = false,
    this.token,
    this.userId,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    String? token,
    String? userId,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      token: token ?? this.token,
      userId: userId ?? this.userId,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Authentication provider
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _checkAuthStatus();
  }

  /// Check if user is already authenticated (from cache)
  Future<void> _checkAuthStatus() async {
    final token = await SecureCacheService.getToken();
    final userId = await SecureCacheService.getString(AppConstants.userIdKey);

    if (token != null && userId != null) {
      state = state.copyWith(
        isAuthenticated: true,
        token: token,
        userId: userId,
      );
    }
  }

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await ApiService.login(email, password);

      if (response['success'] == true) {
        final token = response['token'] as String;
        final userId = response['userId'] as String;

        // Save to secure cache
        await SecureCacheService.setToken(token);
        await SecureCacheService.setString(AppConstants.userIdKey, userId);

        state = state.copyWith(
          isAuthenticated: true,
          token: token,
          userId: userId,
          isLoading: false,
        );

        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Login failed',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    await SecureCacheService.clearToken();
    await SecureCacheService.delete(AppConstants.userIdKey);

    state = AuthState();
  }
}

/// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

