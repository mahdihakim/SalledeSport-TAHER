import 'package:equatable/equatable.dart';
import '../../core/constants/app_constants.dart';

/// Admin entity - extends base user functionality
class Admin extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImageUrl;
  final UserRole role;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final bool isActive;
  final List<String> permissions;

  const Admin({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImageUrl,
    this.role = UserRole.admin,
    required this.createdAt,
    this.lastLoginAt,
    this.isActive = true,
    this.permissions = const [],
  });

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    phoneNumber,
    profileImageUrl,
    role,
    createdAt,
    lastLoginAt,
    isActive,
    permissions,
  ];
}
