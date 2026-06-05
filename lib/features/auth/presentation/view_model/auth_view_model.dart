import 'package:arenaticket_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:arenaticket_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:arenaticket_app/features/auth/presentation/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authViewModelProvider = NotifierProvider<AuthViewModel, AuthState>(
  AuthViewModel.new,
);

class AuthViewModel extends Notifier<AuthState> {
  late final LoginUseCase _loginUseCase;
  late final RegisterUseCase _registerUseCase;

  @override
  AuthState build() {
    _loginUseCase = ref.read(loginUseCaseProvider);
    _registerUseCase = ref.read(registerUseCaseProvider);
    return const AuthState();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(status: AuthStatus.loading, clearMessage: true);

    final result = await _loginUseCase(
      LoginParams(email: email.trim(), password: password),
    );

    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        message: failure.message,
      ),
      (user) => state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        message: 'Welcome back, ${user.gamertag}.',
      ),
    );
  }

  Future<void> register({
    required String firstName,
    required String lastName,
    required String gender,
    required String gamertag,
    required String phone,
    required String email,
    required String password,
    required bool acceptedTerms,
  }) async {
    state = state.copyWith(status: AuthStatus.loading, clearMessage: true);

    final result = await _registerUseCase(
      RegisterParams(
        firstName: firstName.trim(),
        lastName: lastName.trim(),
        gender: gender,
        gamertag: gamertag.trim(),
        phone: phone.trim(),
        email: email.trim(),
        password: password,
        acceptedTerms: acceptedTerms,
      ),
    );

    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        message: failure.message,
      ),
      (_) => state = state.copyWith(
        status: AuthStatus.registered,
        message: 'Account created. Log in to book your next arena seat.',
      ),
    );
  }
}
