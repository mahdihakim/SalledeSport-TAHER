import '../entities/admin.dart';

/// Simplified admin repository
abstract class AdminRepository {
  // User management
  Future<List<Map<String, dynamic>>> getAllUsers();
  Future<Map<String, dynamic>?> getUserById(String id);
  Future<void> updateUserRole(String userId, String role);
  Future<void> toggleUserStatus(String userId, bool isActive);
  Future<void> deleteUser(String id);

  // Statistics
  Future<Map<String, int>> getStats();
  Future<List<Map<String, dynamic>>> getRecentActivity();
}
