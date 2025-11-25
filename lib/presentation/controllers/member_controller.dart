import 'package:get/get.dart';
import '../../domain/entities/sport.dart';
import '../../domain/entities/food.dart';
import '../../domain/entities/meal.dart';
import '../../core/services/supabase_service.dart';
import 'auth_controller.dart';

/// Member Controller - Supabase Integration
class MemberController extends GetxController {
  final _authController = Get.find<AuthController>();
  final _supabase = SupabaseService();

  // Observable data
  final sports = <Sport>[].obs;
  final foods = <Food>[].obs;
  final todayMeals = <Meal>[].obs;
  final isLoading = false.obs;

  // Today's stats
  final todayCalories = 0.0.obs;
  final todayProtein = 0.0.obs;
  final todayCarbs = 0.0.obs;
  final todayFats = 0.0.obs;
  final todayWorkoutMinutes = 0.obs;
  final todaySteps = 0.obs;
  final todayWater = 0.0.obs;

  // Goals
  final calorieGoal = 2000.0;
  final proteinGoal = 150.0;
  final carbsGoal = 200.0;
  final fatsGoal = 70.0;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      await Future.wait([
        loadSports(),
        loadFoods(),
        loadTodayMeals(),
        loadTodayStats(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSports() async {
    try {
      final data = await _supabase.getSports();
      sports.value = data.map((json) => Sport.fromJson(json)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load sports: ${e.toString()}');
    }
  }

  Future<void> loadFoods() async {
    try {
      final data = await _supabase.getFoods();
      foods.value = data.map((json) => Food.fromJson(json)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load foods: ${e.toString()}');
    }
  }

  Future<void> loadTodayMeals() async {
    try {
      final userId = _authController.currentUserId.value;
      if (userId == null) return;

      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);

      final data = await _supabase.getUserMealsByDate(userId, startOfDay);
      todayMeals.value = data.map((json) => Meal.fromJson(json)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load meals: ${e.toString()}');
    }
  }

  Future<void> loadTodayStats() async {
    // Calculate stats from meals
    var totalCal = 0.0;
    var totalProt = 0.0;
    var totalCarb = 0.0;
    var totalFat = 0.0;

    for (var meal in todayMeals) {
      totalCal += meal.totalCalories;
      totalProt += meal.totalProtein;
      totalCarb += meal.totalCarbs;
      totalFat += meal.totalFats;
    }

    todayCalories.value = totalCal;
    todayProtein.value = totalProt;
    todayCarbs.value = totalCarb;
    todayFats.value = totalFat;

    // Load activity stats from Supabase
    try {
      final userId = _authController.currentUserId.value;
      if (userId != null) {
        final today = DateTime.now();
        final startOfDay = DateTime(today.year, today.month, today.day);

        // Get today's activities
        final activities = await _supabase.getUserActivitiesByDate(
          userId,
          startOfDay,
        );

        var totalMinutes = 0;
        for (var activity in activities) {
          totalMinutes += (activity['duration_minutes'] as int? ?? 0);
        }
        todayWorkoutMinutes.value = totalMinutes;

        // Get today's progress (steps, water)
        final progress = await _supabase
            .from('daily_progress')
            .select()
            .eq('user_id', userId)
            .gte('date', startOfDay.toIso8601String())
            .maybeSingle();

        if (progress != null) {
          todaySteps.value = progress['steps'] as int? ?? 0;
          todayWater.value = (progress['water_liters'] as num? ?? 0).toDouble();
        }
      }
    } catch (e) {
      print('Error loading activity stats: $e');
    }
  }

  Future<void> logMeal(
    String mealType,
    double calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    try {
      final userId = _authController.currentUserId.value;
      if (userId == null) return;

      await _supabase.insert('meals', {
        'user_id': userId,
        'meal_type': mealType,
        'meal_time': DateTime.now().toIso8601String(),
        'total_calories': calories,
        'total_protein': protein,
        'total_carbs': carbs,
        'total_fats': fats,
      });

      await loadTodayMeals();
      await loadTodayStats();

      Get.snackbar(
        'Success',
        'Meal logged successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to log meal: ${e.toString()}');
    }
  }

  Future<void> logWater(double liters) async {
    try {
      final userId = _authController.currentUserId.value;
      if (userId == null) return;

      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);

      // Upsert daily progress
      await _supabase.from('daily_progress').upsert({
        'user_id': userId,
        'date': startOfDay.toIso8601String(),
        'water_liters': todayWater.value + liters,
      });

      todayWater.value += liters;
      Get.snackbar(
        'Success',
        '${liters}L water added!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to log water: ${e.toString()}');
    }
  }

  Future<void> startWorkout(Sport sport) async {
    Get.snackbar(
      'Workout Started',
      'Starting ${sport.name}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
