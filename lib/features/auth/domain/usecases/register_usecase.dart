import 'package:arenaticket_app/core/error/failures.dart';
import 'package:arenaticket_app/core/usecases/app_usecase.dart';
import 'package:arenaticket_app/features/auth/data/repositories/auth_repository.dart';
import 'package:arenaticket_app/features/auth/domain/entities/auth_entity.dart';
import 'package:arenaticket_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.read(authRepositoryProvider));
});

class RegisterParams extends Equatable {
  final String firstName;
  final String lastName;
  final String gender;
  final String gamertag;
  final String phone;
  final String email;
  final String password;
  final bool acceptedTerms;

  const RegisterParams({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.gamertag,
    required this.phone,
    required this.email,
    required this.password,
    required this.acceptedTerms,
  });

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        gender,
        gamertag,
        phone,
        email,
        password,
        acceptedTerms,
      ];
}

class RegisterUseCase implements UsecaseWithParams<bool, RegisterParams> {
  final IAuthRepository _authRepository;

  RegisterUseCase(this._authRepository);

  @override
  Future<Either<Failure, bool>> call(RegisterParams params) {
    final user = AuthEntity(
      firstName: params.firstName,
      lastName: params.lastName,
      gender: params.gender,
      gamertag: params.gamertag,
      phone: params.phone,
      email: params.email,
      password: params.password,
      acceptedTerms: params.acceptedTerms,
    );

    return _authRepository.register(user);
  }
}
