import 'package:equatable/equatable.dart';

class AuthEntity extends Equatable {
  final String? userId;
  final String firstName;
  final String lastName;
  final String gender;
  final String gamertag;
  final String phone;
  final String email;
  final String password;
  final bool acceptedTerms;

  const AuthEntity({
    this.userId,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.gamertag,
    required this.phone,
    required this.email,
    required this.password,
    required this.acceptedTerms,
  });

  String get displayName => '$firstName $lastName'.trim();

  @override
  List<Object?> get props => [
        userId,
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
