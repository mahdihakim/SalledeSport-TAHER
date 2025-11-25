import '../../domain/entities/food.dart';
import '../../domain/entities/meal.dart';
import '../../domain/entities/nutrition_plan.dart';
import '../../domain/repositories/nutrition_repository_simple.dart';

/// Complete mock nutrition repository
class NutritionRepositoryImpl implements NutritionRepository {
  final List<Food> _foods = [
    Food(
      id: '1',
      name: 'Chicken Breast',
      category: 'Protein',
      servingSize: 100,
      servingUnit: 'g',
      calories: 165,
      protein: 31,
      carbohydrates: 0,
      fats: 3.6,
      fiber: 0,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '2',
      name: 'Brown Rice',
      category: 'Carbs',
      servingSize: 100,
      servingUnit: 'g',
      calories: 112,
      protein: 2.6,
      carbohydrates: 24,
      fats: 0.9,
      fiber: 1.8,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '3',
      name: 'Broccoli',
      category: 'Vegetables',
      servingSize: 100,
      servingUnit: 'g',
      calories: 34,
      protein: 2.8,
      carbohydrates: 7,
      fats: 0.4,
      fiber: 2.6,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '4',
      name: 'Salmon',
      category: 'Protein',
      servingSize: 100,
      servingUnit: 'g',
      calories: 208,
      protein: 20,
      carbohydrates: 0,
      fats: 13,
      fiber: 0,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '5',
      name: 'Oatmeal',
      category: 'Carbs',
      servingSize: 100,
      servingUnit: 'g',
      calories: 68,
      protein: 2.4,
      carbohydrates: 12,
      fats: 1.4,
      fiber: 1.7,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '6',
      name: 'Eggs',
      category: 'Protein',
      servingSize: 100,
      servingUnit: 'g',
      calories: 155,
      protein: 13,
      carbohydrates: 1.1,
      fats: 11,
      fiber: 0,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '7',
      name: 'Banana',
      category: 'Fruits',
      servingSize: 100,
      servingUnit: 'g',
      calories: 89,
      protein: 1.1,
      carbohydrates: 23,
      fats: 0.3,
      fiber: 2.6,
      createdAt: DateTime.now(),
    ),
    Food(
      id: '8',
      name: 'Almonds',
      category: 'Nuts',
      servingSize: 100,
      servingUnit: 'g',
      calories: 579,
      protein: 21,
      carbohydrates: 22,
      fats: 50,
      fiber: 12,
      createdAt: DateTime.now(),
    ),
  ];

  final List<Meal> _meals = [];
  final List<NutritionPlan> _plans = [];

  @override
  Future<List<Food>> getAllFoods() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_foods);
  }

  @override
  Future<Food?> getFoodById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _foods.firstWhere((f) => f.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Food>> searchFoods(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final q = query.toLowerCase();
    return _foods
        .where(
          (f) =>
              f.name.toLowerCase().contains(q) ||
              f.category.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Future<Food> createFood(Food food) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newFood = Food(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: food.name,
      category: food.category,
      servingSize: food.servingSize,
      servingUnit: food.servingUnit,
      calories: food.calories,
      protein: food.protein,
      carbohydrates: food.carbohydrates,
      fats: food.fats,
      fiber: food.fiber,
      createdAt: DateTime.now(),
    );
    _foods.add(newFood);
    return newFood;
  }

  @override
  Future<Food> updateFood(Food food) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _foods.indexWhere((f) => f.id == food.id);
    if (index != -1) {
      _foods[index] = food;
      return food;
    }
    throw Exception('Food not found');
  }

  @override
  Future<void> deleteFood(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _foods.removeWhere((f) => f.id == id);
  }

  @override
  Future<Meal> logMeal(Meal meal) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Calculate totals from items
    double totalCals = 0, totalProt = 0, totalCarb = 0, totalFat = 0;
    for (var item in meal.items) {
      totalCals += item.calories;
      totalProt += item.protein;
      totalCarb += item.carbs;
      totalFat += item.fats;
    }

    final newMeal = Meal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: meal.userId,
      mealType: meal.mealType,
      items: meal.items,
      dateTime: meal.dateTime,
      totalCalories: totalCals,
      totalProtein: totalProt,
      totalCarbs: totalCarb,
      totalFats: totalFat,
    );
    _meals.add(newMeal);
    return newMeal;
  }

  @override
  Future<List<Meal>> getUserMeals(String userId, DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _meals
        .where(
          (m) =>
              m.userId == userId &&
              m.dateTime.year == date.year &&
              m.dateTime.month == date.month &&
              m.dateTime.day == date.day,
        )
        .toList();
  }

  @override
  Future<void> deleteMeal(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _meals.removeWhere((m) => m.id == id);
  }

  @override
  Future<NutritionPlan> createPlan(NutritionPlan plan) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newPlan = NutritionPlan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: plan.userId,
      name: plan.name,
      description: plan.description,
      dailyCalories: plan.dailyCalories,
      dailyProtein: plan.dailyProtein,
      dailyCarbs: plan.dailyCarbs,
      dailyFats: plan.dailyFats,
      startDate: plan.startDate,
      endDate: plan.endDate,
      isActive: plan.isActive,
      createdAt: DateTime.now(),
    );
    _plans.add(newPlan);
    return newPlan;
  }

  @override
  Future<List<NutritionPlan>> getUserPlans(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _plans.where((p) => p.userId == userId).toList();
  }

  @override
  Future<NutritionPlan?> getActivePlan(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _plans.firstWhere((p) => p.userId == userId && p.isActive);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> deletePlan(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _plans.removeWhere((p) => p.id == id);
  }

  @override
  Future<Map<String, dynamic>> getDailyStats(
    String userId,
    DateTime date,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final meals = await getUserMeals(userId, date);

    double totalCalories = 0;
    double totalProtein = 0;
    double totalCarbs = 0;
    double totalFats = 0;

    for (var meal in meals) {
      totalCalories += meal.totalCalories;
      totalProtein += meal.totalProtein;
      totalCarbs += meal.totalCarbs;
      totalFats += meal.totalFats;
    }

    return {
      'calories': totalCalories,
      'protein': totalProtein,
      'carbs': totalCarbs,
      'fats': totalFats,
      'meals': meals.length,
    };
  }
}
