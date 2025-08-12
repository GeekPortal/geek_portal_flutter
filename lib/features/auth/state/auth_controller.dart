import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api_client.dart';
import '../../../core/auth_token.dart';

class AuthState {
  final bool isLoading;
  final String? error;
  const AuthState({this.isLoading = false, this.error});

  AuthState copyWith({bool? isLoading, String? error}) =>
      AuthState(isLoading: isLoading ?? this.isLoading, error: error);
}

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._read) : super(const AuthState());
  final Ref _read;

  Future<bool> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final dio = await _read.read(apiClientProvider.future);
      final response = await dio.post(
        '/login',
        data: {
          'username': usernameOrEmail,
          'password': password,
          'device_name': 'FlutterApp',
        },
      );
      final token = response.data['token'] as String?;
      if (token != null) {
        await _read.read(authTokenStoreProvider).save(token);
        dio.options.headers['Authorization'] = 'Bearer $token';
        return true;
      }
      return false;
    } on DioException catch (e) {
      state = state.copyWith(error: e.message);
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> register({
    required String email,
    required String username,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final dio = await _read.read(apiClientProvider.future);
      await dio.post(
        '/register',
        data: {'email': email, 'username': username, 'password': password},
      );
      // после регистрации сразу логиним
      return await login(usernameOrEmail: username, password: password);
    } on DioException catch (e) {
      state = state.copyWith(error: e.message);
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) => AuthController(ref),
);
