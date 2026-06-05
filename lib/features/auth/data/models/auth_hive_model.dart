import 'package:arenaticket_app/core/constants/hive_table_constant.dart';
import 'package:arenaticket_app/features/auth/domain/entities/auth_entity.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'auth_hive_model.g.dart';

@HiveType(typeId: HiveTableConstant.userTypeId)
class AuthHiveModel extends HiveObject {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String firstName;

  @HiveField(2)
  final String lastName;

  @HiveField(3)
  final String gender;

  @HiveField(4)
  final String gamertag;

  @HiveField(5)
  final String phone;

  @HiveField(6)
  final String email;

  @HiveField(7)
  final String password;

  @HiveField(8)
  final bool acceptedTerms;

  AuthHiveModel({
    String? userId,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.gamertag,
    required this.phone,
    required this.email,
    required this.password,
    required this.acceptedTerms,
  }) : userId = userId ?? const Uuid().v4();

  factory AuthHiveModel.fromEntity(AuthEntity entity) {
    return AuthHiveModel(
      userId: entity.userId,
      firstName: entity.firstName,
      lastName: entity.lastName,
      gender: entity.gender,
      gamertag: entity.gamertag,
      phone: entity.phone,
      email: entity.email.toLowerCase(),
      password: entity.password,
      acceptedTerms: entity.acceptedTerms,
    );
  }

  AuthEntity toEntity() {
    return AuthEntity(
      userId: userId,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      gamertag: gamertag,
      phone: phone,
      email: email,
      password: password,
      acceptedTerms: acceptedTerms,
    );
  }
}
