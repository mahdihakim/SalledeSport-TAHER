import 'package:get/get.dart';
import '../../domain/entities/sport.dart';
import '../../domain/entities/food.dart';
import 'auth_controller.dart';

/// Admin Controller - Complete gym management
class AdminController extends GetxController {
  final _authController = Get.find<AuthController>();

  // Observable data
  final users = <Map<String, dynamic>>[].obs;
  final sports = <Sport>[].obs;
  final foods = <Food>[].obs;
  final isLoading = false.obs;

  // Statistics
  final totalUsers = 1234.obs;
  final totalTrainers = 45.obs;
  final totalSports = 28.obs;
  final totalNutritionItems = 856.obs;
  final activeMembers = 987.obs;
  final monthlyRevenue = 45600.obs;
  final newSignups = 23.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      await Future.wait([loadUsers(), loadSports(), loadFoods(), loadStats()]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadUsers() async {
    // Mock users
    users.value = List.generate(
      50,
      (i) => {
        'id': 'user_$i',
        'name': 'User ${i + 1}',
        'email': 'user${i + 1}@gym.com',
        'role': ['Member', 'Trainer', 'Admin'][i % 3],
        'status': i % 10 == 0 ? 'Inactive' : 'Active',
        'joinDate': DateTime.now().subtract(Duration(days: i * 5)),
      },
    );
  }

  Future<void> loadSports() async {
    // Complete sports list
    sports.value = [
      Sport(
        id: '1',
        name: 'Bench Press',
        description: 'Chest exercise',
        category: 'Strength',
        caloriesPerHour: 220,
        difficulty: 'Intermediate',
        muscleGroups: ['Chest', 'Triceps'],
        equipment: ['Barbell', 'Bench'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '2',
        name: 'Running',
        description: 'Cardio workout',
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
        description: 'Leg exercise',
        category: 'Strength',
        caloriesPerHour: 250,
        difficulty: 'Intermediate',
        muscleGroups: ['Quads', 'Glutes'],
        equipment: ['Barbell'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '4',
        name: 'Deadlift',
        description: 'Full body exercise',
        category: 'Strength',
        caloriesPerHour: 280,
        difficulty: 'Advanced',
        muscleGroups: ['Back', 'Legs'],
        equipment: ['Barbell'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '5',
        name: 'Cycling',
        description: 'Low impact cardio',
        category: 'Cardio',
        caloriesPerHour: 450,
        difficulty: 'Beginner',
        muscleGroups: ['Legs'],
        equipment: ['Bike'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '6',
        name: 'Pull-ups',
        description: 'Back exercise',
        category: 'Strength',
        caloriesPerHour: 240,
        difficulty: 'Intermediate',
        muscleGroups: ['Back', 'Biceps'],
        equipment: ['Pull-up Bar'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '7',
        name: 'Yoga',
        description: 'Flexibility workout',
        category: 'Flexibility',
        caloriesPerHour: 180,
        difficulty: 'Beginner',
        muscleGroups: ['Full Body'],
        equipment: ['Mat'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '8',
        name: 'Boxing',
        description: 'Combat cardio',
        category: 'Cardio',
        caloriesPerHour: 700,
        difficulty: 'Intermediate',
        muscleGroups: ['Full Body'],
        equipment: ['Gloves', 'Bag'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '9',
        name: 'Swimming',
        description: 'Full body cardio',
        category: 'Cardio',
        caloriesPerHour: 500,
        difficulty: 'Intermediate',
        muscleGroups: ['Full Body'],
        equipment: [],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '10',
        name: 'Plank',
        description: 'Core exercise',
        category: 'Core',
        caloriesPerHour: 150,
        difficulty: 'Beginner',
        muscleGroups: ['Core'],
        equipment: [],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '11',
        name: 'Shoulder Press',
        description: 'Shoulder exercise',
        category: 'Strength',
        caloriesPerHour: 210,
        difficulty: 'Intermediate',
        muscleGroups: ['Shoulders'],
        equipment: ['Dumbbells'],
        createdAt: DateTime.now(),
      ),
      Sport(
        id: '12',
        name: 'Leg Press',
        description: 'Leg machine exercise',
        category: 'Strength',
        caloriesPerHour: 260,
        difficulty: 'Beginner',
        muscleGroups: ['Quads', 'Glutes'],
        equipment: ['Leg Press Machine'],
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> loadFoods() async {
    // Complete food database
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
      Food(
        id: '4',
        name: 'Salmon',
        category: 'Protein',
        servingSize: 100,
        calories: 208,
        protein: 20,
        carbohydrates: 0,
        fats: 13,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '5',
        name: 'Oatmeal',
        category: 'Carbs',
        servingSize: 100,
        calories: 68,
        protein: 2.4,
        carbohydrates: 12,
        fats: 1.4,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '6',
        name: 'Eggs',
        category: 'Protein',
        servingSize: 100,
        calories: 155,
        protein: 13,
        carbohydrates: 1.1,
        fats: 11,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '7',
        name: 'Banana',
        category: 'Fruits',
        servingSize: 100,
        calories: 89,
        protein: 1.1,
        carbohydrates: 23,
        fats: 0.3,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '8',
        name: 'Almonds',
        category: 'Nuts',
        servingSize: 100,
        calories: 579,
        protein: 21,
        carbohydrates: 22,
        fats: 50,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '9',
        name: 'Sweet Potato',
        category: 'Carbs',
        servingSize: 100,
        calories: 86,
        protein: 1.6,
        carbohydrates: 20,
        fats: 0.1,
        createdAt: DateTime.now(),
      ),
      Food(
        id: '10',
        name: 'Greek Yogurt',
        category: 'Protein',
        servingSize: 100,
        calories: 59,
        protein: 10,
        carbohydrates: 3.6,
        fats: 0.4,
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> loadStats() async {
    // Stats loaded from observable values
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> createSport(Sport sport) async {
    sports.add(sport);
    totalSports.value++;
    Get.snackbar(
      'Success',
      'Sport added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> deleteSport(String id) async {
    sports.removeWhere((s) => s.id == id);
    totalSports.value--;
    Get.snackbar(
      'Success',
      'Sport removed!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> createFood(Food food) async {
    foods.add(food);
    totalNutritionItems.value++;
    Get.snackbar('Success', 'Food added!', snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> deleteFood(String id) async {
    foods.removeWhere((f) => f.id == id);
    totalNutritionItems.value--;
    Get.snackbar(
      'Success',
      'Food removed!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> toggleUserStatus(String userId) async {
    final userIndex = users.indexWhere((u) => u['id'] == userId);
    if (userIndex != -1) {
      final user = users[userIndex];
      user['status'] = user['status'] == 'Active' ? 'Inactive' : 'Active';
      users[userIndex] = user;
      users.refresh();
      Get.snackbar(
        'Success',
        'User status updated!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> changeUserRole(String userId, String newRole) async {
    final userIndex = users.indexWhere((u) => u['id'] == userId);
    if (userIndex != -1) {
      final user = users[userIndex];
      user['role'] = newRole;
      users[userIndex] = user;
      users.refresh();
      Get.snackbar(
        'Success',
        'User role changed to $newRole!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> deleteUser(String userId) async {
    users.removeWhere((u) => u['id'] == userId);
    totalUsers.value--;
    Get.snackbar(
      'Success',
      'User deleted!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  List<Map<String, dynamic>> searchUsers(String query) {
    if (query.isEmpty) return users;
    final q = query.toLowerCase();
    return users
        .where(
          (u) =>
              u['name'].toString().toLowerCase().contains(q) ||
              u['email'].toString().toLowerCase().contains(q),
        )
        .toList();
  }
}
