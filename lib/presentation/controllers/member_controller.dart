import 'package:get/get.dart';
import '../../domain/entities/sport.dart';
import '../../domain/entities/food.dart';
import '../../domain/entities/meal.dart';
import 'auth_controller.dart';

/// Member Controller - Everything a gym member needs
class MemberController extends GetxController {
  final _authController = Get.find<AuthController>();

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
    // Mock sports data
    sports.value = [
      Sport(
        id: '1',
        name: 'Bench Press',
        description: 'Chest workout',
        category: 'Strength',
        caloriesPerHour: 220,
        difficulty: 'Intermediate',
        muscleGroups: ['Chest', 'Triceps'],
        equipment: ['Barbell'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '2',
        name: 'Running',
        description: 'Cardio exercise',
        category: 'Cardio',
        caloriesPerHour: 600,
        difficulty: 'Beginner',
        muscleGroups: ['Legs'],
        equipment: [],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '3',
        name: 'Squats',
        description: 'Leg workout',
        category: 'Strength',
        caloriesPerHour: 250,
        difficulty: 'Intermediate',
        muscleGroups: ['Quads', 'Glutes'],
        equipment: ['Barbell'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '4',
        name: 'Yoga',
        description: 'Flexibility',
        category: 'Flexibility',
        caloriesPerHour: 180,
        difficulty: 'Beginner',
        muscleGroups: ['Full Body'],
        equipment: ['Mat'],
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> loadFoods() async {
    // Mock food database
    foods.value = [
      Food(
        id: '1',
        name: 'Chicken Breast',
        category: 'Protein',
        servingSize: 100,
        calories: 165,
        protein: 31,
        carbohydrates: 0,
        fats: 3.6,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '2',
        name: 'Brown Rice',
        category: 'Carbs',
        servingSize: 100,
        calories: 112,
        protein: 2.6,
        carbohydrates: 24,
        fats: 0.9,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '3',
        name: 'Broccoli',
        category: 'Vegetables',
        servingSize: 100,
        calories: 34,
        protein: 2.8,
        carbohydrates: 7,
        fats: 0.4,
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> loadTodayMeals() async {
    // Mock today's meals
    todayMeals.value = [
      Meal(
        id: '1',
        userId: _authController.currentUserId.value ?? '',
        mealType: 'Breakfast',
        dateTime: DateTime.now(),
        items: const [],
        totalCalories: 450,
        totalProtein: 25,
        totalCarbs: 50,
        totalFats: 15,
      ),
      Meal(
        id: '2',
        userId: _authController.currentUserId.value ?? '',
        mealType: 'Lunch',
        dateTime: DateTime.now(),
        items: const [],
        totalCalories: 650,
        totalProtein: 40,
        totalCarbs: 70,
        totalFats: 20,
      ),
    ];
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

    // Mock activity stats
    todayWorkoutMinutes.value = 45;
    todaySteps.value = 8432;
    todayWater.value = 1.5;
  }

  Future<void> logMeal(
    String mealType,
    double calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    final newMeal = Meal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: _authController.currentUserId.value ?? '',
      mealType: mealType,
      dateTime: DateTime.now(),
      items: const [],
      totalCalories: calories,
      totalProtein: protein,
      totalCarbs: carbs,
      totalFats: fats,
    );

    todayMeals.add(newMeal);
    await loadTodayStats();

    Get.snackbar(
      'Success',
      'Meal logged successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> logWater(double liters) async {
    todayWater.value += liters;
    Get.snackbar(
      'Success',
      '${liters}L water added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> startWorkout(Sport sport) async {
    Get.snackbar(
      'Workout Started',
      'Starting ${sport.name}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
