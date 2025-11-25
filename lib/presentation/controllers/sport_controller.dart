import 'package:get/get.dart';
import '../../domain/entities/sport.dart';
import '../../core/services/supabase_service.dart';

/// Sport Management Controller
class SportController extends GetxController {
  final _supabase = SupabaseService();

  // Observable lists
  final sports = <Sport>[].obs;
  final filteredSports = <Sport>[].obs;

  // Search and filter
  final searchQuery = ''.obs;
  final selectedCategory = 'all'.obs;
  final selectedDifficulty = 'all'.obs;

  // Statistics
  final totalSports = 0.obs;
  final categoryCounts = <String, int>{}.obs;

  // Loading state
  final isLoading = false.obs;

  // Categories
  final categories = <String>[
    'all',
    'Cardio',
    'Strength',
    'Flexibility',
    'Sports',
    'Mixed',
  ].obs;

  final difficulties = <String>[
    'all',
    'Beginner',
    'Intermediate',
    'Advanced',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    loadSports();
  }

  /// Load all sports from Supabase
  Future<void> loadSports() async {
    isLoading.value = true;
    try {
      final data = await _supabase.from('sports').select().order('name');

      sports.value = data.map<Sport>((json) => Sport.fromJson(json)).toList();
      filteredSports.value = sports;
      totalSports.value = sports.length;
      _calculateStatistics();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load sports: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Search sports by name or description
  void searchSports(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Filter by difficulty
  void filterByDifficulty(String difficulty) {
    selectedDifficulty.value = difficulty;
    _applyFilters();
  }

  /// Apply all filters
  void _applyFilters() {
    var result = sports.toList();

    // Search filter
    if (searchQuery.value.isNotEmpty) {
      result = result.where((sport) {
        final query = searchQuery.value.toLowerCase();
        return sport.name.toLowerCase().contains(query) ||
            sport.description.toLowerCase().contains(query);
      }).toList();
    }

    // Category filter
    if (selectedCategory.value != 'all') {
      result = result
          .where((sport) => sport.category == selectedCategory.value)
          .toList();
    }

    // Difficulty filter
    if (selectedDifficulty.value != 'all') {
      result = result
          .where((sport) => sport.difficulty == selectedDifficulty.value)
          .toList();
    }

    filteredSports.value = result;
  }

  /// Calculate category statistics
  void _calculateStatistics() {
    categoryCounts.clear();
    for (var sport in sports) {
      categoryCounts[sport.category] =
          (categoryCounts[sport.category] ?? 0) + 1;
    }
  }

  /// Get sport by ID
  Sport? getSportById(String id) {
    try {
      return sports.firstWhere((sport) => sport.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get sports by category
  List<Sport> getSportsByCategory(String category) {
    return sports.where((sport) => sport.category == category).toList();
  }

  /// Create new sport
  Future<void> createSport(Sport sport) async {
    try {
      await _supabase.from('sports').insert(sport.toJson());
      await loadSports();
      Get.snackbar(
        'Success',
        'Sport "${sport.name}" created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create sport: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Update sport
  Future<void> updateSport(Sport sport) async {
    try {
      await _supabase.from('sports').update(sport.toJson()).eq('id', sport.id);
      await loadSports();
      Get.snackbar(
        'Success',
        'Sport updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update sport: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Delete sport
  Future<void> deleteSport(String id) async {
    try {
      await _supabase.from('sports').delete().eq('id', id);
      await loadSports();
      Get.snackbar(
        'Success',
        'Sport deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete sport: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = 'all';
    selectedDifficulty.value = 'all';
    filteredSports.value = sports;
  }
}
