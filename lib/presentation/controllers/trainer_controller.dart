import 'package:get/get.dart';
import '../../domain/entities/nutrition_plan.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/weekly_workout_plan.dart';
import '../../domain/entities/workout_programs.dart';
import '../../../core/constants/app_constants.dart';
import 'auth_controller.dart';

/// Trainer Controller - Complete member management system
class TrainerController extends GetxController {
  final _authController = Get.find<AuthController>();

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
    // Mock members with full physical data
    members.value = List.generate(24, (i) {
      final now = DateTime.now();
      return User(
        id: 'member_$i',
        email: 'member${i + 1}@gym.com',
        name: 'Member ${i + 1}',
        role: UserRole.member,
        phoneNumber: '+1234567${i.toString().padLeft(3, '0')}',
        gender: i % 3 == 0 ? 'male' : (i % 3 == 1 ? 'female' : 'other'),
        dateOfBirth: DateTime(1990 + (i % 15), 1 + (i % 12), 1 + (i % 28)),
        height: 160.0 + (i * 2), // 160-206 cm
        weight: 60.0 + (i * 3), // 60-129 kg
        fitnessGoal: [
          'weight_loss',
          'muscle_gain',
          'general_fitness',
          'endurance',
        ][i % 4],
        fitnessLevel: ['beginner', 'intermediate', 'advanced'][i % 3],
        monthlyGoal: i % 2 == 0
            ? 'Lose 4kg this month'
            : 'Gain 2kg muscle this month',
        dailyWaterGoal: 2.5 + (i % 3) * 0.5, // 2.5-3.5 liters
        specialProgramType: i % 3 == 0
            ? 'cardio_weight_loss'
            : (i % 3 == 1 ? 'muscle_building' : null),
        trainerId: 'trainer_1',
        membershipType: ['basic', 'premium', 'vip'][i % 3],
        membershipStartDate: now.subtract(Duration(days: i * 10)),
        membershipEndDate: now.add(Duration(days: 365 - (i * 5))),
        createdAt: now.subtract(Duration(days: i * 10)),
        updatedAt: now,
      );
    });
    totalMembers.value = members.length;
  }

  Future<void> loadWorkoutPlans() async {
    // Load pre-made workout programs
    workoutPlans.value = [
      CardioProgram.beginnerWeightLoss(
        id: 'cardio_beginner_1',
        trainerId: 'trainer_1',
      ),
      CardioProgram.intermediateWeightLoss(
        id: 'cardio_intermediate_1',
        trainerId: 'trainer_1',
      ),
      MuscleBuildingProgram.beginnerMuscleGain(
        id: 'muscle_beginner_1',
        trainerId: 'trainer_1',
      ),
      MuscleBuildingProgram.intermediateHypertrophy(
        id: 'muscle_intermediate_1',
        trainerId: 'trainer_1',
      ),
      MuscleBuildingProgram.advancedPowerBuilding(
        id: 'muscle_advanced_1',
        trainerId: 'trainer_1',
      ),
    ];
  }

  Future<void> loadNutritionPlans() async {
    // Mock nutrition plans
    nutritionPlans.value = [
      NutritionPlan(
        id: 'nutrition_1',
        userId: '',
        trainerId: 'trainer_1',
        name: 'Weight Loss Nutrition',
        description: '1800 calorie deficit diet for fat loss',
        goal: 'Lose 0.5kg per week',
        dailyCalories: 1800,
        dailyProtein: 140,
        dailyCarbs: 150,
        dailyFats: 60,
        startDate: DateTime.now(),
        durationDays: 30,
        isActive: true,
        createdAt: DateTime.now(),
      ),
      NutritionPlan(
        id: 'nutrition_2',
        userId: '',
        trainerId: 'trainer_1',
        name: 'Muscle Gain Nutrition',
        description: '3000 calorie surplus diet for muscle growth',
        goal: 'Gain 0.5kg per week',
        dailyCalories: 3000,
        dailyProtein: 200,
        dailyCarbs: 350,
        dailyFats: 90,
        startDate: DateTime.now(),
        durationDays: 60,
        isActive: true,
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> loadTodaySessions() async {
    // Mock today's sessions
    todaySessions.value = [
      {
        'id': '1',
        'clientName': 'John Doe',
        'time': '09:00 - 10:00',
        'type': 'Upper Body Strength',
        'status': 'scheduled',
      },
      {
        'id': '2',
        'clientName': 'Jane Smith',
        'time': '14:00 - 15:00',
        'type': 'HIIT Training',
        'status': 'scheduled',
      },
      {
        'id': '3',
        'clientName': 'Mike Johnson',
        'time': '17:00 - 18:00',
        'type': 'Core & Cardio',
        'status': 'scheduled',
      },
    ];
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
