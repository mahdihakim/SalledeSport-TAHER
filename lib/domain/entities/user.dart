import 'package:equatable/equatable.dart';
import '../../../core/constants/app_constants.dart';

/// User entity - Member role
class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? phoneNumber;
  final String? profileImageUrl;
  final DateTime? dateOfBirth;
  final String? gender; // 'male', 'female', 'other'
  final double? height; // in cm
  final double? weight; // in kg
  final String?
  fitnessGoal; // 'weight_loss', 'muscle_gain', 'general_fitness', 'endurance'
  final String? fitnessLevel; // 'beginner', 'intermediate', 'advanced'
  final List<String>? medicalConditions;
  final String? trainerId; // Assigned trainer ID
  final DateTime? membershipStartDate;
  final DateTime? membershipEndDate;
  final String? membershipType; // 'basic', 'premium', 'vip'
  final String? monthlyGoal; // Monthly fitness goal description
  final String? weeklyNutritionPlanId; // Assigned weekly nutrition plan ID
  final double? dailyWaterGoal; // Daily water intake goal in liters
  final String? weeklyWorkoutPlanId; // Assigned weekly workout plan ID
  final String?
  specialProgramType; // 'cardio_weight_loss', 'muscle_building', null
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.phoneNumber,
    this.profileImageUrl,
    this.dateOfBirth,
    this.gender,
    this.height,
    this.weight,
    this.fitnessGoal,
    this.fitnessLevel,
    this.medicalConditions,
    this.trainerId,
    this.membershipStartDate,
    this.membershipEndDate,
    this.membershipType,
    this.monthlyGoal,
    this.weeklyNutritionPlanId,
    this.dailyWaterGoal,
    this.weeklyWorkoutPlanId,
    this.specialProgramType,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get hasPremiumMembership =>
      membershipEndDate != null && membershipEndDate!.isAfter(DateTime.now());

  bool get hasTrainer => trainerId != null;

  int? get age {
    if (dateOfBirth == null) return null;
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }

  double? get bmi {
    if (height == null || weight == null || height! <= 0) return null;
    final heightInMeters = height! / 100;
    return weight! / (heightInMeters * heightInMeters);
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']?.toString() ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      role: UserRole.fromString(json['role'] as String? ?? 'MEMBER'),
      phoneNumber: json['phone_number'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'] as String)
          : null,
      gender: json['gender'] as String?,
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      fitnessGoal: json['fitness_goal'] as String?,
      fitnessLevel: json['fitness_level'] as String?,
      medicalConditions: json['medical_conditions'] != null
          ? List<String>.from(json['medical_conditions'] as List)
          : null,
      trainerId: json['trainer_id']?.toString(),
      membershipStartDate: json['membership_start_date'] != null
          ? DateTime.parse(json['membership_start_date'] as String)
          : null,
      membershipEndDate: json['membership_end_date'] != null
          ? DateTime.parse(json['membership_end_date'] as String)
          : null,
      membershipType: json['membership_type'] as String?,
      monthlyGoal: json['monthly_goal'] as String?,
      weeklyNutritionPlanId: json['weekly_nutrition_plan_id']?.toString(),
      dailyWaterGoal: (json['daily_water_goal'] as num?)?.toDouble(),
      weeklyWorkoutPlanId: json['weekly_workout_plan_id']?.toString(),
      specialProgramType: json['special_program_type'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role.value,
      'phone_number': phoneNumber,
      'profile_image_url': profileImageUrl,
      'date_of_birth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'height': height,
      'weight': weight,
      'fitness_goal': fitnessGoal,
      'fitness_level': fitnessLevel,
      'medical_conditions': medicalConditions,
      'trainer_id': trainerId,
      'membership_start_date': membershipStartDate?.toIso8601String(),
      'membership_end_date': membershipEndDate?.toIso8601String(),
      'membership_type': membershipType,
      'monthly_goal': monthlyGoal,
      'weekly_nutrition_plan_id': weeklyNutritionPlanId,
      'daily_water_goal': dailyWaterGoal,
      'weekly_workout_plan_id': weeklyWorkoutPlanId,
      'special_program_type': specialProgramType,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    UserRole? role,
    String? phoneNumber,
    String? profileImageUrl,
    DateTime? dateOfBirth,
    String? gender,
    double? height,
    double? weight,
    String? fitnessGoal,
    String? fitnessLevel,
    List<String>? medicalConditions,
    String? trainerId,
    DateTime? membershipStartDate,
    DateTime? membershipEndDate,
    String? membershipType,
    String? monthlyGoal,
    String? weeklyNutritionPlanId,
    double? dailyWaterGoal,
    String? weeklyWorkoutPlanId,
    String? specialProgramType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      trainerId: trainerId ?? this.trainerId,
      membershipStartDate: membershipStartDate ?? this.membershipStartDate,
      membershipEndDate: membershipEndDate ?? this.membershipEndDate,
      membershipType: membershipType ?? this.membershipType,
      monthlyGoal: monthlyGoal ?? this.monthlyGoal,
      weeklyNutritionPlanId:
          weeklyNutritionPlanId ?? this.weeklyNutritionPlanId,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
      weeklyWorkoutPlanId: weeklyWorkoutPlanId ?? this.weeklyWorkoutPlanId,
      specialProgramType: specialProgramType ?? this.specialProgramType,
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
    dateOfBirth,
    gender,
    height,
    weight,
    fitnessGoal,
    fitnessLevel,
    medicalConditions,
    trainerId,
    membershipStartDate,
    membershipEndDate,
    membershipType,
    monthlyGoal,
    weeklyNutritionPlanId,
    dailyWaterGoal,
    weeklyWorkoutPlanId,
    specialProgramType,
    createdAt,
    updatedAt,
  ];
}
