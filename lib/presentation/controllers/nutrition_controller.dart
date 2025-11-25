import 'package:get/get.dart';
import '../../domain/entities/food.dart';
import '../../domain/entities/meal.dart';
import '../../domain/entities/nutrition_plan.dart';
import '../../core/services/supabase_service.dart';

/// Nutrition Management Controller
class NutritionController extends GetxController {
  final _supabase = SupabaseService();

  // Observable lists
  final foods = <Food>[].obs;
  final filteredFoods = <Food>[].obs;
  final meals = <Meal>[].obs;
  final nutritionPlans = <NutritionPlan>[].obs;

  // Search and filter
  final searchQuery = ''.obs;
  final selectedCategory = 'all'.obs;
  final selectedTab = 0.obs; // 0: Foods, 1: Meals, 2: Plans

  // Statistics
  final totalFoods = 0.obs;
  final totalMeals = 0.obs;
  final totalPlans = 0.obs;
  final categoryCounts = <String, int>{}.obs;

  // Loading state
  final isLoading = false.obs;

  // Categories
  final foodCategories = <String>[
    'all',
    'Protein',
    'Carbs',
    'Fats',
    'Vegetables',
    'Fruits',
    'Dairy',
    'Grains',
    'Snacks',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    loadAllData();
  }

  /// Load all nutrition data
  Future<void> loadAllData() async {
    isLoading.value = true;
    try {
      await Future.wait([loadFoods(), loadMeals(), loadNutritionPlans()]);
    } finally {
      isLoading.value = false;
    }
  }

  /// Load all foods from Supabase
  Future<void> loadFoods() async {
    try {
      final data = await _supabase.from('foods').select().order('name');

      foods.value = data.map<Food>((json) => Food.fromJson(json)).toList();
      filteredFoods.value = foods;
      totalFoods.value = foods.length;
      _calculateStatistics();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load foods: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Load all meals
  Future<void> loadMeals() async {
    try {
      // For now, just set empty list since we need user context
      // In a real app, this would load meals for the current user
      meals.value = [];
      totalMeals.value = meals.length;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load meals: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Load all nutrition plans
  Future<void> loadNutritionPlans() async {
    try {
      // For now, just set empty list since we need user context
      // In a real app, this would load plans for the current user
      nutritionPlans.value = [];
      totalPlans.value = nutritionPlans.length;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load nutrition plans: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Search foods
  void searchFoods(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Apply filters
  void _applyFilters() {
    var result = foods.toList();

    // Search filter
    if (searchQuery.value.isNotEmpty) {
      result = result.where((food) {
        final query = searchQuery.value.toLowerCase();
        return food.name.toLowerCase().contains(query) ||
            food.category.toLowerCase().contains(query);
      }).toList();
    }

    // Category filter
    if (selectedCategory.value != 'all') {
      result = result
          .where((food) => food.category == selectedCategory.value)
          .toList();
    }

    filteredFoods.value = result;
  }

  /// Calculate statistics
  void _calculateStatistics() {
    categoryCounts.clear();
    for (var food in foods) {
      categoryCounts[food.category] = (categoryCounts[food.category] ?? 0) + 1;
    }
  }

  /// Get food by ID
  Food? getFoodById(String id) {
    try {
      return foods.firstWhere((food) => food.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get meal by ID
  Meal? getMealById(String id) {
    try {
      return meals.firstWhere((meal) => meal.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get nutrition plan by ID
  NutritionPlan? getNutritionPlanById(String id) {
    try {
      return nutritionPlans.firstWhere((plan) => plan.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Create new food
  Future<void> createFood(Food food) async {
    try {
      await _supabase.from('foods').insert(food.toJson());
      await loadFoods();
      Get.snackbar(
        'Success',
        'Food "${food.name}" created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create food: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Update food
  Future<void> updateFood(Food food) async {
    try {
      await _supabase.from('foods').update(food.toJson()).eq('id', food.id);
      await loadFoods();
      Get.snackbar(
        'Success',
        'Food updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update food: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Delete food
  Future<void> deleteFood(String id) async {
    try {
      await _supabase.from('foods').delete().eq('id', id);
      await loadFoods();
      Get.snackbar(
        'Success',
        'Food deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete food: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Log meal
  Future<void> logMeal(Meal meal) async {
    try {
      await _supabase.from('meals').insert(meal.toJson());
      await loadMeals();
      Get.snackbar(
        'Success',
        'Meal logged successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to log meal: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Clear filters
  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = 'all';
    filteredFoods.value = foods;
  }
}
