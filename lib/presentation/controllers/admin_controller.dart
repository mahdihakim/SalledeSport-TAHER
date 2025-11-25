import 'package:get/get.dart';
import '../../domain/entities/user.dart';
import '../../../core/constants/app_constants.dart';

/// Comprehensive Admin Management Controller
class AdminController extends GetxController {
  // Members Management
  final members = <User>[].obs;
  final filteredMembers = <User>[].obs;
  final memberSearchQuery = ''.obs;

  // Coaches Management
  final coaches = <Map<String, dynamic>>[].obs;
  final filteredCoaches = <Map<String, dynamic>>[].obs;

  // Classes & Schedule
  final classes = <Map<String, dynamic>>[].obs;
  final selectedDate = DateTime.now().obs;

  // Membership Plans
  final membershipPlans = <Map<String, dynamic>>[].obs;

  // Notifications
  final notifications = <Map<String, dynamic>>[].obs;

  // Roles & Permissions (RBAC)
  final roles = <Map<String, dynamic>>[].obs;
  final permissions = <String>[].obs;

  // Analytics Data
  final monthlyMembersData = <Map<String, dynamic>>[].obs;
  final monthlyRevenueData = <Map<String, dynamic>>[].obs;
  final attendanceData = <Map<String, dynamic>>[].obs;

  // Statistics
  final totalMembers = 1234.obs;
  final totalCoaches = 45.obs;
  final activeClasses = 28.obs;
  final monthlyRevenue = 45600.obs;
  final todayAttendance = 156.obs;
  final newSignupsThisMonth = 23.obs;

  // Additional statistics for dashboard
  final totalUsers = 1234.obs;
  final newSignups = 23.obs;
  final totalTrainers = 45.obs;
  final totalSports = 12.obs;
  final totalNutritionItems = 156.obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAllData();
  }

  Future<void> loadAllData() async {
    isLoading.value = true;
    try {
      await Future.wait([
        loadMembers(),
        loadCoaches(),
        loadClasses(),
        loadMembershipPlans(),
        loadNotifications(),
        loadRoles(),
        loadAnalytics(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  // ==================== MEMBERS MANAGEMENT ====================

  Future<void> loadMembers() async {
    members.value = List.generate(50, (i) {
      final now = DateTime.now();
      return User(
        id: 'member_$i',
        email: 'member${i + 1}@gym.com',
        name: 'Member ${i + 1}',
        role: UserRole.member,
        phoneNumber: '+1234567${i.toString().padLeft(3, '0')}',
        gender: ['male', 'female', 'other'][i % 3],
        dateOfBirth: DateTime(1985 + (i % 20), 1 + (i % 12), 1 + (i % 28)),
        height: 160.0 + (i * 2),
        weight: 60.0 + (i * 1.5),
        fitnessGoal: [
          'weight_loss',
          'muscle_gain',
          'general_fitness',
          'endurance',
        ][i % 4],
        membershipType: ['basic', 'premium', 'vip'][i % 3],
        membershipStartDate: now.subtract(Duration(days: i * 10)),
        membershipEndDate: now.add(Duration(days: 365 - (i * 3))),
        createdAt: now.subtract(Duration(days: i * 10)),
        updatedAt: now,
      );
    });
    filteredMembers.value = members;
    totalMembers.value = members.length;
  }

  void searchMembers(String query) {
    memberSearchQuery.value = query;
    if (query.isEmpty) {
      filteredMembers.value = members;
    } else {
      filteredMembers.value = members
          .where(
            (m) =>
                m.name.toLowerCase().contains(query.toLowerCase()) ||
                m.email.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
  }

  void filterMembersByMembership(String type) {
    if (type == 'all') {
      filteredMembers.value = members;
    } else {
      filteredMembers.value = members
          .where((m) => m.membershipType == type)
          .toList();
    }
  }

  Map<String, dynamic> getMemberAttendance(String memberId) {
    return {'thisMonth': 18, 'lastMonth': 22, 'total': 156, 'streak': 5};
  }

  // ==================== COACHES MANAGEMENT ====================

  Future<void> loadCoaches() async {
    coaches.value = List.generate(
      15,
      (i) => {
        'id': 'coach_$i',
        'name': 'Coach ${i + 1}',
        'email': 'coach${i + 1}@gym.com',
        'photo': 'https://i.pravatar.cc/150?img=${i + 10}',
        'specialization': [
          'Strength Training',
          'Yoga',
          'HIIT',
          'Cardio',
          'CrossFit',
        ][i % 5],
        'experience': 2 + (i % 8),
        'rating': 4.0 + (i % 10) * 0.1,
        'activeClients': 15 + (i * 2),
        'certifications': ['CPT', 'Nutrition', 'Sports Science'][i % 3],
        'availability': ['Morning', 'Afternoon', 'Evening'][i % 3],
        'status': i % 10 == 0 ? 'on_leave' : 'active',
      },
    );
    filteredCoaches.value = coaches;
    totalCoaches.value = coaches.length;
  }

  void searchCoaches(String query) {
    if (query.isEmpty) {
      filteredCoaches.value = coaches;
    } else {
      filteredCoaches.value = coaches
          .where(
            (c) =>
                c['name'].toString().toLowerCase().contains(
                  query.toLowerCase(),
                ) ||
                c['specialization'].toString().toLowerCase().contains(
                  query.toLowerCase(),
                ),
          )
          .toList();
    }
  }

  // ==================== CLASSES & SCHEDULE ====================

  Future<void> loadClasses() async {
    classes.value = List.generate(
      20,
      (i) => {
        'id': 'class_$i',
        'name': [
          'Yoga Flow',
          'HIIT Training',
          'Spin Class',
          'Boxing',
          'CrossFit',
        ][i % 5],
        'instructor': 'Coach ${(i % 15) + 1}',
        'time': '${8 + (i % 12)}:00',
        'duration': [45, 60, 90][i % 3],
        'capacity': 20 + (i % 10),
        'enrolled': 10 + (i % 15),
        'date': DateTime.now().add(Duration(days: i % 7)),
        'level': ['Beginner', 'Intermediate', 'Advanced'][i % 3],
        'category': ['Cardio', 'Strength', 'Flexibility', 'Mixed'][i % 4],
      },
    );
    activeClasses.value = classes.length;
  }

  List<Map<String, dynamic>> getClassesForDate(DateTime date) {
    return classes.where((c) {
      final classDate = c['date'] as DateTime;
      return classDate.year == date.year &&
          classDate.month == date.month &&
          classDate.day == date.day;
    }).toList();
  }

  // ==================== MEMBERSHIP PLANS ====================

  Future<void> loadMembershipPlans() async {
    membershipPlans.value = [
      {
        'id': 'basic',
        'name': 'Basic',
        'description': 'Perfect for getting started',
        'price': 29.99,
        'duration': 'monthly',
        'features': [
          'Access to gym equipment',
          'Locker room access',
          '1 guest pass per month',
        ],
        'color': 0xFF4CAF50,
        'popular': false,
      },
      {
        'id': 'premium',
        'name': 'Premium',
        'description': 'Most popular choice',
        'price': 49.99,
        'duration': 'monthly',
        'features': [
          'All Basic features',
          'Unlimited group classes',
          'Personal trainer consultation',
          '3 guest passes per month',
          'Nutrition guidance',
        ],
        'color': 0xFF9C27B0,
        'popular': true,
      },
      {
        'id': 'vip',
        'name': 'VIP',
        'description': 'Ultimate fitness experience',
        'price': 99.99,
        'duration': 'monthly',
        'features': [
          'All Premium features',
          '4 PT sessions per month',
          'Sauna & spa access',
          'Priority booking',
          'Custom meal plans',
          'Unlimited guest passes',
        ],
        'color': 0xFFFF5722,
        'popular': false,
      },
      {
        'id': 'annual_basic',
        'name': 'Annual Basic',
        'description': 'Save 20% with annual plan',
        'price': 287.88,
        'duration': 'annual',
        'features': [
          'All Basic features',
          '2 free months',
          'Free gym merchandise',
        ],
        'color': 0xFF2196F3,
        'popular': false,
      },
    ];
  }

  // ==================== NOTIFICATIONS ====================

  Future<void> loadNotifications() async {
    notifications.value = List.generate(
      10,
      (i) => {
        'id': 'notif_$i',
        'title': [
          'New Member Joined',
          'Payment Received',
          'Class Full',
          'Membership Expiring',
        ][i % 4],
        'message':
            'This is notification ${i + 1} with details about the event.',
        'type': ['info', 'success', 'warning', 'error'][i % 4],
        'timestamp': DateTime.now().subtract(Duration(hours: i * 2)),
        'read': i % 3 == 0,
        'targetUsers': i % 2 == 0 ? 'all' : 'members',
      },
    );
  }

  Future<void> sendNotification({
    required String title,
    required String message,
    required String type,
    required String target,
  }) async {
    notifications.insert(0, {
      'id': 'notif_${DateTime.now().millisecondsSinceEpoch}',
      'title': title,
      'message': message,
      'type': type,
      'timestamp': DateTime.now(),
      'read': false,
      'targetUsers': target,
    });
    Get.snackbar(
      'Success',
      'Notification sent to $target users!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ==================== ROLES & PERMISSIONS (RBAC) ====================

  Future<void> loadRoles() async {
    roles.value = [
      {
        'id': 'admin',
        'name': 'Administrator',
        'description': 'Full system access',
        'users': 5,
        'permissions': ['all'],
        'color': 0xFFFF5722,
      },
      {
        'id': 'trainer',
        'name': 'Trainer',
        'description': 'Manage clients and plans',
        'users': 45,
        'permissions': [
          'view_members',
          'manage_plans',
          'schedule_classes',
          'view_analytics',
        ],
        'color': 0xFF9C27B0,
      },
      {
        'id': 'member',
        'name': 'Member',
        'description': 'Access gym facilities',
        'users': 1234,
        'permissions': ['view_schedule', 'book_classes', 'view_profile'],
        'color': 0xFF00BCD4,
      },
      {
        'id': 'receptionist',
        'name': 'Receptionist',
        'description': 'Front desk operations',
        'users': 8,
        'permissions': ['check_in', 'view_members', 'manage_bookings'],
        'color': 0xFF4CAF50,
      },
    ];

    permissions.value = [
      'view_members',
      'manage_members',
      'view_coaches',
      'manage_coaches',
      'view_schedule',
      'manage_schedule',
      'book_classes',
      'manage_classes',
      'view_analytics',
      'manage_payments',
      'send_notifications',
      'manage_roles',
      'all',
    ];
  }

  void assignRoleToUser(String userId, String roleId) {
    Get.snackbar(
      'Success',
      'Role assigned successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ==================== ANALYTICS ====================

  Future<void> loadAnalytics() async {
    // Monthly members growth
    monthlyMembersData.value = List.generate(
      12,
      (i) => {
        'month': [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ][i],
        'members': 900 + (i * 30) + (i % 3) * 20,
      },
    );

    // Monthly revenue
    monthlyRevenueData.value = List.generate(
      12,
      (i) => {
        'month': [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ][i],
        'revenue': 35000 + (i * 2000) + (i % 4) * 3000,
      },
    );

    // Weekly attendance
    attendanceData.value = List.generate(
      7,
      (i) => {
        'day': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][i],
        'attendance': 120 + (i * 10) - (i == 6 ? 50 : 0),
      },
    );
  }

  // Payment simulation
  Future<Map<String, dynamic>> simulatePayment({
    required String planId,
    required String userId,
    required String method,
  }) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate processing
    return {
      'success': true,
      'transactionId': 'TXN${DateTime.now().millisecondsSinceEpoch}',
      'amount': membershipPlans.firstWhere((p) => p['id'] == planId)['price'],
      'timestamp': DateTime.now(),
    };
  }
}
