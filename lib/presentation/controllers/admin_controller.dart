import 'package:get/get.dart';
import '../../domain/entities/sport.dart';
import '../../domain/entities/food.dart';
import '../../core/services/supabase_service.dart';

class Member {
  final String id;
  final String name;
  final String email;
  final String membership;
  final String membershipType;
  final String status;
  final String joinDate;
  final String? imageUrl;
  final String? fitnessGoal;
  final DateTime? membershipEndDate;
  final String? phoneNumber;
  final String? gender;
  final double? height;
  final double? weight;
  final DateTime? dateOfBirth;

  Member({
    required this.id,
    required this.name,
    required this.email,
    required this.membership,
    required this.status,
    required this.joinDate,
    this.imageUrl,
    this.fitnessGoal,
    this.membershipEndDate,
    this.phoneNumber,
    this.gender,
    this.height,
    this.weight,
    this.dateOfBirth,
  }) : membershipType = membership.toLowerCase();
}

/// Admin Controller - Supabase Integration
class AdminController extends GetxController {
  final _supabase = SupabaseService();

  // Observable data
  final users = <Map<String, dynamic>>[].obs;
  final sports = <Sport>[].obs;
  final foods = <Food>[].obs;
  final isLoading = false.obs;

  // Members data
  final members = <Member>[].obs;
  final filteredMembers = <Member>[].obs;
  final memberSearchQuery = ''.obs;

  // Coaches data
  final coaches = <Map<String, dynamic>>[].obs;
  final filteredCoaches = <Map<String, dynamic>>[].obs;

  // Classes data
  final classes = <Map<String, dynamic>>[].obs;
  final selectedDate = DateTime.now().obs;

  // Membership plans
  final membershipPlans = <Map<String, dynamic>>[].obs;

  // Notifications
  final notifications = <Map<String, dynamic>>[].obs;

  // Roles and permissions
  final roles = <Map<String, dynamic>>[].obs;
  final permissions = <Map<String, dynamic>>[].obs;

  // Statistics
  final totalUsers = 1234.obs;
  final totalMembers = 987.obs;
  final totalTrainers = 45.obs;
  final totalSports = 28.obs;
  final totalNutritionItems = 856.obs;
  final activeMembers = 987.obs;
  final activeClasses = 15.obs;
  final monthlyRevenue = 45600.obs;
  final newSignups = 23.obs;
  final newSignupsThisMonth = 23.obs;
  final todayAttendance = 145.obs;

  // Analytics data
  final monthlyMembersData = <Map<String, dynamic>>[].obs;
  final monthlyRevenueData = <Map<String, dynamic>>[].obs;
  final attendanceData = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
    _initializeMockData();
  }

  void _initializeMockData() {
    // Initialize members
    members.value = [
      Member(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        membership: 'Premium',
        status: 'Active',
        joinDate: '2024-01-15',
        imageUrl: null,
        fitnessGoal: 'weight_loss',
        membershipEndDate: DateTime.now().add(const Duration(days: 365)),
      ),
      Member(
        id: '2',
        name: 'Jane Smith',
        email: 'jane@example.com',
        membership: 'Basic',
        status: 'Active',
        joinDate: '2024-02-20',
        imageUrl: null,
        fitnessGoal: 'muscle_gain',
        membershipEndDate: DateTime.now().add(const Duration(days: 180)),
      ),
      Member(
        id: '3',
        name: 'Mike Johnson',
        email: 'mike@example.com',
        membership: 'Premium',
        status: 'Active',
        joinDate: '2024-03-10',
        imageUrl: null,
        fitnessGoal: 'general_fitness',
        membershipEndDate: DateTime.now().add(const Duration(days: 365)),
      ),
    ];
    filteredMembers.value = members;

    // Initialize coaches
    coaches.value = [
      {
        'id': '1',
        'name': 'Coach Sarah',
        'email': 'sarah@gym.com',
        'specialty': 'Strength Training',
        'experience': '5 years',
        'rating': 4.8,
        'clients': 25,
        'imageUrl': null,
      },
      {
        'id': '2',
        'name': 'Coach Mike',
        'email': 'mike@gym.com',
        'specialty': 'Cardio',
        'experience': '3 years',
        'rating': 4.6,
        'clients': 18,
        'imageUrl': null,
      },
    ];
    filteredCoaches.value = coaches;

    // Initialize classes
    classes.value = [
      {
        'id': '1',
        'name': 'Morning Yoga',
        'instructor': 'Coach Sarah',
        'time': '07:00 AM',
        'duration': 60,
        'capacity': 20,
        'enrolled': 15,
        'date': DateTime.now(),
      },
      {
        'id': '2',
        'name': 'HIIT Training',
        'instructor': 'Coach Mike',
        'time': '09:00 AM',
        'duration': 45,
        'capacity': 15,
        'enrolled': 12,
        'date': DateTime.now(),
      },
    ];

    // Initialize membership plans
    membershipPlans.value = [
      {
        'id': '1',
        'name': 'Basic',
        'price': 29.99,
        'duration': 'Monthly',
        'features': ['Gym Access', 'Locker'],
      },
      {
        'id': '2',
        'name': 'Premium',
        'price': 59.99,
        'duration': 'Monthly',
        'features': ['Gym Access', 'Classes', 'Personal Trainer', 'Sauna'],
      },
    ];

    // Initialize analytics data
    monthlyMembersData.value = [
      {'month': 'Jan', 'count': 850},
      {'month': 'Feb', 'count': 920},
      {'month': 'Mar', 'count': 987},
    ];

    monthlyRevenueData.value = [
      {'month': 'Jan', 'revenue': 35000},
      {'month': 'Feb', 'revenue': 42000},
      {'month': 'Mar', 'revenue': 45600},
    ];

    attendanceData.value = [
      {'day': 'Mon', 'count': 145},
      {'day': 'Tue', 'count': 132},
      {'day': 'Wed', 'count': 156},
      {'day': 'Thu', 'count': 140},
      {'day': 'Fri', 'count': 168},
      {'day': 'Sat', 'count': 189},
      {'day': 'Sun', 'count': 98},
    ];

    // Initialize roles
    roles.value = [
      {
        'id': '1',
        'name': 'Admin',
        'users': 5,
        'permissions': ['all'],
      },
      {
        'id': '2',
        'name': 'Trainer',
        'users': 45,
        'permissions': ['manage_clients', 'create_plans'],
      },
      {
        'id': '3',
        'name': 'Member',
        'users': 987,
        'permissions': ['view_profile', 'book_classes'],
      },
    ];

    // Initialize permissions
    permissions.value = [
      {'id': '1', 'name': 'Manage Users', 'key': 'manage_users'},
      {'id': '2', 'name': 'Manage Plans', 'key': 'manage_plans'},
      {'id': '3', 'name': 'View Analytics', 'key': 'view_analytics'},
      {'id': '4', 'name': 'Manage Clients', 'key': 'manage_clients'},
      {'id': '5', 'name': 'Create Plans', 'key': 'create_plans'},
      {'id': '6', 'name': 'View Profile', 'key': 'view_profile'},
      {'id': '7', 'name': 'Book Classes', 'key': 'book_classes'},
    ];
  }

  // Member methods
  void searchMembers(String query) {
    memberSearchQuery.value = query;
    if (query.isEmpty) {
      filteredMembers.value = members;
    } else {
      final q = query.toLowerCase();
      filteredMembers.value = members
          .where(
            (m) =>
                m.name.toLowerCase().contains(q) ||
                m.email.toLowerCase().contains(q),
          )
          .toList();
    }
  }

  void filterMembersByMembership(String? membership) {
    if (membership == null || membership.isEmpty || membership == 'All') {
      filteredMembers.value = members;
    } else {
      filteredMembers.value = members
          .where((m) => m.membership == membership)
          .toList();
    }
  }

  List<Map<String, dynamic>> getMemberAttendance(String memberId) {
    // Return mock attendance data for a member
    return [
      {
        'date': DateTime.now().subtract(const Duration(days: 0)),
        'attended': true,
        'thisMonth': 12,
        'total': 145,
        'streak': 5,
        'lastMonth': 10,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 1)),
        'attended': true,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 2)),
        'attended': false,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 3)),
        'attended': true,
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 4)),
        'attended': true,
      },
    ];
  }

  // Coach methods
  void searchCoaches(String query) {
    if (query.isEmpty) {
      filteredCoaches.value = coaches;
    } else {
      final q = query.toLowerCase();
      filteredCoaches.value = coaches
          .where(
            (c) =>
                c['name'].toString().toLowerCase().contains(q) ||
                c['specialty'].toString().toLowerCase().contains(q),
          )
          .toList();
    }
  }

  // Classes methods
  List<Map<String, dynamic>> getClassesForDate(DateTime date) {
    return classes
        .where(
          (c) =>
              (c['date'] as DateTime).day == date.day &&
              (c['date'] as DateTime).month == date.month &&
              (c['date'] as DateTime).year == date.year,
        )
        .toList();
  }

  // Payment simulation
  Future<Map<String, dynamic>> simulatePayment({
    required String planId,
    required String userId,
    required String method,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    Get.snackbar(
      'Success',
      'Payment processed successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
    return {
      'success': true,
      'transactionId': 'TXN${DateTime.now().millisecondsSinceEpoch}',
      'amount': 59.99,
    };
  }

  // Notification methods
  Future<void> sendNotification({
    required String title,
    required String message,
    required String type,
    required String target,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    notifications.add({
      'title': title,
      'message': message,
      'type': type,
      'target': target,
      'timestamp': DateTime.now().toIso8601String(),
    });
    Get.snackbar(
      'Success',
      'Notification sent!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Role management
  Future<void> assignRoleToUser(String userId, String roleId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    Get.snackbar(
      'Success',
      'Role assigned successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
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
    try {
      final data = await _supabase
          .from('profiles')
          .select()
          .order('created_at');
      users.value = data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load users: ${e.toString()}');
    }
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
