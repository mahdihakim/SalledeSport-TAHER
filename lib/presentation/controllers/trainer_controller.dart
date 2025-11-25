import 'package:get/get.dart';
import '../../domain/entities/nutrition_plan.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/weekly_workout_plan.dart';
import '../../core/services/supabase_service.dart';
import 'auth_controller.dart';

/// Trainer Controller - Supabase Integration
class TrainerController extends GetxController {
  final _authController = Get.find<AuthController>();
  final _supabase = SupabaseService();

  // Observable data
  final members = <User>[].obs; // All members assigned to this trainer
  final workoutPlans = <WeeklyWorkoutPlan>[].obs;
  final nutritionPlans = <NutritionPlan>[].obs;
  final todaySessions = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  // Stats
  final totalMembers = 0.obs;
  final todaySessionsCount = 3.obs;
  final plansCreated = 45.obs;
  final rating = 4.8.obs;
  final monthlyRevenue = 3800.obs;
  final newClientsThisMonth = 5.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      await Future.wait([
        loadMembers(),
        loadWorkoutPlans(),
        loadNutritionPlans(),
        loadTodaySessions(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMembers() async {
    try {
      final trainerId = _authController.currentUserId.value;
      if (trainerId == null) return;

      final data = await _supabase.getTrainerClients(trainerId);
      members.value = data.map((json) => User.fromJson(json)).toList();
      totalMembers.value = members.length;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load members: ${e.toString()}');
    }
  }

  Future<void> loadWorkoutPlans() async {
    try {
      final trainerId = _authController.currentUserId.value;
      if (trainerId == null) return;

      final data = await _supabase.getTrainerPlans(trainerId);
      workoutPlans.value = data
          .map((json) => WeeklyWorkoutPlan.fromJson(json))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load workout plans: ${e.toString()}');
    }
  }

  Future<void> loadNutritionPlans() async {
    try {
      final trainerId = _authController.currentUserId.value;
      if (trainerId == null) return;

      final data = await _supabase
          .from('nutrition_plans')
          .select()
          .eq('trainer_id', trainerId)
          .order('created_at', ascending: false);

      nutritionPlans.value = data
          .map((json) => NutritionPlan.fromJson(json))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load nutrition plans: ${e.toString()}');
    }
  }

  Future<void> loadTodaySessions() async {
    try {
      final trainerId = _authController.currentUserId.value;
      if (trainerId == null) return;

      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final data = await _supabase
          .from('training_sessions')
          .select('''
          *,
          user:users(name)
        ''')
          .eq('trainer_id', trainerId)
          .gte('session_time', startOfDay.toIso8601String())
          .lt('session_time', endOfDay.toIso8601String())
          .order('session_time');

      todaySessions.value = data;
    } catch (e) {
      print('Error loading sessions: $e');
    }
  }

  // Update member's physical data
  Future<void> updateMemberPhysicalData(
    String memberId, {
    double? height,
    double? weight,
    String? monthlyGoal,
    double? dailyWaterGoal,
  }) async {
    final index = members.indexWhere((m) => m.id == memberId);
    if (index != -1) {
      final member = members[index];
      members[index] = member.copyWith(
        height: height ?? member.height,
        weight: weight ?? member.weight,
        monthlyGoal: monthlyGoal ?? member.monthlyGoal,
        dailyWaterGoal: dailyWaterGoal ?? member.dailyWaterGoal,
        updatedAt: DateTime.now(),
      );
      members.refresh();
      Get.snackbar(
        'Success',
        'Member data updated!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Assign weekly workout plan to member
  Future<void> assignWeeklyWorkout(
    String memberId,
    String workoutPlanId,
  ) async {
    final index = members.indexWhere((m) => m.id == memberId);
    if (index != -1) {
      final member = members[index];
      members[index] = member.copyWith(
        weeklyWorkoutPlanId: workoutPlanId,
        updatedAt: DateTime.now(),
      );
      members.refresh();
      Get.snackbar(
        'Success',
        'Weekly workout plan assigned!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Assign weekly nutrition plan to member
  Future<void> assignWeeklyNutrition(
    String memberId,
    String nutritionPlanId,
  ) async {
    final index = members.indexWhere((m) => m.id == memberId);
    if (index != -1) {
      final member = members[index];
      members[index] = member.copyWith(
        weeklyNutritionPlanId: nutritionPlanId,
        updatedAt: DateTime.now(),
      );
      members.refresh();
      Get.snackbar(
        'Success',
        'Nutrition plan assigned!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Assign special program (cardio or muscle building)
  Future<void> assignSpecialProgram(String memberId, String programType) async {
    final index = members.indexWhere((m) => m.id == memberId);
    if (index != -1) {
      final member = members[index];
      members[index] = member.copyWith(
        specialProgramType: programType,
        updatedAt: DateTime.now(),
      );
      members.refresh();
      Get.snackbar(
        'Success',
        'Special program assigned!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Get member count (statistics)
  int getMemberCount() {
    return members.length;
  }

  // Get members on cardio program
  int getCardioMemberCount() {
    return members
        .where((m) => m.specialProgramType == 'cardio_weight_loss')
        .length;
  }

  // Get members on muscle building program
  int getMuscleBuildingMemberCount() {
    return members
        .where((m) => m.specialProgramType == 'muscle_building')
        .length;
  }

  // Get member statistics
  Map<String, dynamic> getMemberStats(String memberId) {
    final member = members.firstWhere((m) => m.id == memberId);
    return {
      'name': member.name,
      'weight': member.weight,
      'height': member.height,
      'bmi': member.bmi,
      'age': member.age,
      'monthlyGoal': member.monthlyGoal,
      'dailyWaterGoal': member.dailyWaterGoal,
      'specialProgram': member.specialProgramType,
      'membershipType': member.membershipType,
      'workoutsCompleted': 45,
      'adherenceRate': 0.85,
    };
  }

  // Get member by ID
  User? getMemberById(String memberId) {
    try {
      return members.firstWhere((m) => m.id == memberId);
    } catch (e) {
      return null;
    }
  }

  // Create custom workout plan
  Future<void> createCustomWorkoutPlan(WeeklyWorkoutPlan plan) async {
    workoutPlans.add(plan);
    plansCreated.value++;
    Get.snackbar(
      'Success',
      'Custom workout plan created!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Create nutrition plan
  Future<void> createNutritionPlan(NutritionPlan plan) async {
    nutritionPlans.add(plan);
    Get.snackbar(
      'Success',
      'Nutrition plan created!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
