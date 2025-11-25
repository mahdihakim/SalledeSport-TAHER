import '../entities/food.dart';
import '../entities/meal.dart';
import '../entities/nutrition_plan.dart';

/// Simplified nutrition repository
abstract class NutritionRepository {
  // Food management
  Future<List<Food>> getAllFoods();
  Future<Food?> getFoodById(String id);
  Future<List<Food>> searchFoods(String query);
  Future<Food> createFood(Food food);
  Future<Food> updateFood(Food food);
  Future<void> deleteFood(String id);

  // Meal logging
  Future<Meal> logMeal(Meal meal);
  Future<List<Meal>> getUserMeals(String userId, DateTime date);
  Future<void> deleteMeal(String id);

  // Nutrition plans
  Future<NutritionPlan> createPlan(NutritionPlan plan);
  Future<List<NutritionPlan>> getUserPlans(String userId);
  Future<NutritionPlan?> getActivePlan(String userId);
  Future<void> deletePlan(String id);

  // Stats
  Future<Map<String, dynamic>> getDailyStats(String userId, DateTime date);
}
