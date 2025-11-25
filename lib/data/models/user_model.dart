import '../../domain/entities/user.dart' as domain;
import '../../core/constants/app_constants.dart';

/// User Model - Data layer representation of User entity
/// Extends domain User entity and adds JSON serialization
class UserModel extends domain.User {
  const UserModel({
    required super.id,
    required super.email,
    required super.name,
    required super.role,
    super.phoneNumber,
    super.profileImageUrl,
    super.dateOfBirth,
    super.gender,
    super.height,
    super.weight,
    super.fitnessGoal,
    super.fitnessLevel,
    super.medicalConditions,
    super.trainerId,
    super.membershipStartDate,
    super.membershipEndDate,
    super.membershipType,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      role: UserRole.fromString(json['role'] as String),
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
      gender: json['gender'] as String?,
      height: json['height'] != null
          ? (json['height'] as num).toDouble()
          : null,
      weight: json['weight'] != null
          ? (json['weight'] as num).toDouble()
          : null,
      fitnessGoal: json['fitnessGoal'] as String?,
      fitnessLevel: json['fitnessLevel'] as String?,
      medicalConditions: json['medicalConditions'] != null
          ? List<String>.from(json['medicalConditions'] as List)
          : null,
      trainerId: json['trainerId'] as String?,
      membershipStartDate: json['membershipStartDate'] != null
          ? DateTime.parse(json['membershipStartDate'] as String)
          : null,
      membershipEndDate: json['membershipEndDate'] != null
          ? DateTime.parse(json['membershipEndDate'] as String)
          : null,
      membershipType: json['membershipType'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role.value,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'height': height,
      'weight': weight,
      'fitnessGoal': fitnessGoal,
      'fitnessLevel': fitnessLevel,
      'medicalConditions': medicalConditions,
      'trainerId': trainerId,
      'membershipStartDate': membershipStartDate?.toIso8601String(),
      'membershipEndDate': membershipEndDate?.toIso8601String(),
      'membershipType': membershipType,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create UserModel from domain User entity
  factory UserModel.fromEntity(domain.User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      name: user.name,
      role: user.role,
      phoneNumber: user.phoneNumber,
      profileImageUrl: user.profileImageUrl,
      dateOfBirth: user.dateOfBirth,
      gender: user.gender,
      height: user.height,
      weight: user.weight,
      fitnessGoal: user.fitnessGoal,
      fitnessLevel: user.fitnessLevel,
      medicalConditions: user.medicalConditions,
      trainerId: user.trainerId,
      membershipStartDate: user.membershipStartDate,
      membershipEndDate: user.membershipEndDate,
      membershipType: user.membershipType,
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
    );
  }
}
