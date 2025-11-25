import '../entities/sport.dart';

/// Repository interface for sports/activities management
abstract class SportRepository {
  /// Get all sports/activities
  Future<List<Sport>> getAllSports();

  /// Get sport by ID
  Future<Sport?> getSportById(String id);

  /// Get sports by category
  Future<List<Sport>> getSportsByCategory(String category);

  /// Search sports by name
  Future<List<Sport>> searchSports(String query);

  /// Create new sport (admin only)
  Future<Sport> createSport(Sport sport);

  /// Update sport (admin only)
  Future<Sport> updateSport(Sport sport);

  /// Delete sport (admin only)
  Future<void> deleteSport(String id);

  /// Get sport categories
  Future<List<String>> getCategories();
}
