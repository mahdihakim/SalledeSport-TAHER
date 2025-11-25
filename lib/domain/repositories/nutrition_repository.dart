import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/food.dart';
import '../entities/meal.dart';
import '../entities/nutrition_plan.dart';

/// Repository interface for nutrition management
abstract class NutritionRepository {
  // Food management
  Future<Either<Failure, List<Food>>> getAllFoods();
  Future<Either<Failure, Food>> getFoodById(String id);
  Future<Either<Failure, List<Food>>> searchFoods(String query);
  Future<Either<Failure, List<Food>>> getFoodsByCategory(String category);
  Future<Either<Failure, Food>> createFood(Food food);
  Future<Either<Failure, Food>> updateFood(Food food);
  Future<Either<Failure, void>> deleteFood(String id);

  // Meal logging
  Future<Either<Failure, Meal>> logMeal(Meal meal);
  Future<Either<Failure, List<Meal>>> getUserMeals(
    String userId,
    DateTime date,
  );
  Future<Either<Failure, List<Meal>>> getUserMealsDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Either<Failure, Meal>> updateMeal(Meal meal);
  Future<Either<Failure, void>> deleteMeal(String id);

  // Nutrition plans
  Future<Either<Failure, NutritionPlan>> createNutritionPlan(
    NutritionPlan plan,
  );
  Future<Either<Failure, List<NutritionPlan>>> getUserNutritionPlans(
    String userId,
  );
  Future<Either<Failure, NutritionPlan>> getActiveNutritionPlan(String userId);
  Future<Either<Failure, NutritionPlan>> updateNutritionPlan(
    NutritionPlan plan,
  );
  Future<Either<Failure, void>> deleteNutritionPlan(String id);

  // Nutrition statistics
  Future<Either<Failure, Map<String, dynamic>>> getDailyNutritionStats(
    String userId,
    DateTime date,
  );
  Future<Either<Failure, Map<String, dynamic>>> getWeeklyNutritionStats(
    String userId,
    DateTime weekStart,
  );
}
