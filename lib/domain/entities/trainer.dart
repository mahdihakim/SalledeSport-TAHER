import 'package:equatable/equatable.dart';
import '../../../core/constants/app_constants.dart';

/// Trainer entity
class Trainer extends Equatable {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? phoneNumber;
  final String? profileImageUrl;
  final String? bio;
  final List<String>?
  specializations; // 'strength', 'cardio', 'yoga', 'pilates', etc.
  final List<String>? certifications;
  final int? experienceYears;
  final double? rating; // 0.0 to 5.0
  final int? totalClients;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Trainer({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.phoneNumber,
    this.profileImageUrl,
    this.bio,
    this.specializations,
    this.certifications,
    this.experienceYears,
    this.rating,
    this.totalClients,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  Trainer copyWith({
    String? id,
    String? email,
    String? name,
    UserRole? role,
    String? phoneNumber,
    String? profileImageUrl,
    String? bio,
    List<String>? specializations,
    List<String>? certifications,
    int? experienceYears,
    double? rating,
    int? totalClients,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Trainer(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      specializations: specializations ?? this.specializations,
      certifications: certifications ?? this.certifications,
      experienceYears: experienceYears ?? this.experienceYears,
      rating: rating ?? this.rating,
      totalClients: totalClients ?? this.totalClients,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    role,
    phoneNumber,
    profileImageUrl,
    bio,
    specializations,
    certifications,
    experienceYears,
    rating,
    totalClients,
    isAvailable,
    createdAt,
    updatedAt,
  ];
}
