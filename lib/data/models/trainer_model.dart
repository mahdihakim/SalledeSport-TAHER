import '../../domain/entities/trainer.dart' as domain;
import '../../core/constants/app_constants.dart';

/// Trainer Model - Data layer representation of Trainer entity
class TrainerModel extends domain.Trainer {
  const TrainerModel({
    required super.id,
    required super.email,
    required super.name,
    required super.role,
    super.phoneNumber,
    super.profileImageUrl,
    super.bio,
    super.specializations,
    super.certifications,
    super.experienceYears,
    super.rating,
    super.totalClients,
    required super.isAvailable,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create TrainerModel from JSON
  factory TrainerModel.fromJson(Map<String, dynamic> json) {
    return TrainerModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      role: UserRole.fromString(json['role'] as String),
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      bio: json['bio'] as String?,
      specializations: json['specializations'] != null
          ? List<String>.from(json['specializations'] as List)
          : null,
      certifications: json['certifications'] != null
          ? List<String>.from(json['certifications'] as List)
          : null,
      experienceYears: json['experienceYears'] as int?,
      rating: json['rating'] != null
          ? (json['rating'] as num).toDouble()
          : null,
      totalClients: json['totalClients'] as int?,
      isAvailable: json['isAvailable'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert TrainerModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role.value,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'specializations': specializations,
      'certifications': certifications,
      'experienceYears': experienceYears,
      'rating': rating,
      'totalClients': totalClients,
      'isAvailable': isAvailable,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create TrainerModel from domain Trainer entity
  factory TrainerModel.fromEntity(domain.Trainer trainer) {
    return TrainerModel(
      id: trainer.id,
      email: trainer.email,
      name: trainer.name,
      role: trainer.role,
      phoneNumber: trainer.phoneNumber,
      profileImageUrl: trainer.profileImageUrl,
      bio: trainer.bio,
      specializations: trainer.specializations,
      certifications: trainer.certifications,
      experienceYears: trainer.experienceYears,
      rating: trainer.rating,
      totalClients: trainer.totalClients,
      isAvailable: trainer.isAvailable,
      createdAt: trainer.createdAt,
      updatedAt: trainer.updatedAt,
    );
  }
}
