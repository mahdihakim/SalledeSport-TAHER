import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/admin_controller.dart';
import '../../controllers/sport_controller.dart';
import '../../controllers/nutrition_controller.dart';
import '../../../domain/entities/user.dart';
import 'members_management_page.dart';
import 'coaches_management_page.dart';
import 'classes_schedule_page.dart';
import 'membership_plans_page.dart';
import 'notifications_page.dart';
import 'analytics_dashboard_page.dart';
import 'role_management_page.dart';

/// Admin Dashboard - Main hub for administrators
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final _authController = Get.find<AuthController>();
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AdminHomePage(),
    const UsersManagementPage(),
    const SportsManagementPage(),
    const NutritionManagementPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Show notifications
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                enabled: false,
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(_authController.currentUserName.value ?? 'Admin'),
                  subtitle: Text(_authController.currentUserEmail.value ?? ''),
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'settings',
                child: ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Settings'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'logout',
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'logout') {
                _authController.logout();
              }
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Users',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_outlined),
            selectedIcon: Icon(Icons.sports),
            label: 'Sports',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: 'Nutrition',
          ),
        ],
      ),
    );
  }
}

/// Admin Home Page - Overview and statistics
class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.find<AdminController>();

    return Obx(
      () => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: AppTheme.adminGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.admin_panel_settings,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome Back, Admin!',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'System Overview',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Statistics Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              _buildStatCard(
                'Total Users',
                '${_controller.totalUsers.value}',
                Icons.people,
                AppTheme.memberColor,
                '+${_controller.newSignups.value}',
              ),
              _buildStatCard(
                'Active Trainers',
                '${_controller.totalTrainers.value}',
                Icons.fitness_center,
                AppTheme.trainerColor,
                '+5%',
              ),
              _buildStatCard(
                'Sports & Activities',
                '${_controller.totalSports.value}',
                Icons.sports,
                AppTheme.info,
                '+2',
              ),
              _buildStatCard(
                'Nutrition Items',
                '${_controller.totalNutritionItems.value}',
                Icons.restaurant,
                AppTheme.success,
                '+34',
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Management Section
          const Text(
            'Management',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
            children: [
              _buildManagementCard(
                'Members',
                'Manage member profiles, attendance & memberships',
                Icons.people,
                Colors.purple,
                () => Get.to(() => const MembersManagementPage()),
              ),
              _buildManagementCard(
                'Coaches',
                'Manage coaches, specializations & schedules',
                Icons.fitness_center,
                Colors.pink,
                () => Get.to(() => const CoachesManagementPage()),
              ),
              _buildManagementCard(
                'Classes',
                'Schedule classes & manage bookings',
                Icons.calendar_today,
                Colors.cyan,
                () => Get.to(() => const ClassesSchedulePage()),
              ),
              _buildManagementCard(
                'Plans',
                'Membership plans & pricing',
                Icons.card_membership,
                Colors.green,
                () => Get.to(() => const MembershipPlansPage()),
              ),
              _buildManagementCard(
                'Notifications',
                'Send & manage notifications',
                Icons.notifications,
                Colors.orange,
                () => Get.to(() => const NotificationsPage()),
              ),
              _buildManagementCard(
                'Analytics',
                'View stats & reports',
                Icons.analytics,
                Colors.blue,
                () => Get.to(() => const AnalyticsDashboardPage()),
              ),
              _buildManagementCard(
                'Roles',
                'Manage roles & permissions',
                Icons.security,
                Colors.red,
                () => Get.to(() => const RoleManagementPage()),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Recent Activity
          const Text(
            'Recent Activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                _buildActivityTile(
                  'New user registered',
                  'John Doe joined as Member',
                  Icons.person_add,
                  AppTheme.memberColor,
                ),
                const Divider(height: 1),
                _buildActivityTile(
                  'Trainer approved',
                  'Sarah Smith approved as Trainer',
                  Icons.check_circle,
                  AppTheme.success,
                ),
                const Divider(height: 1),
                _buildActivityTile(
                  'New sport added',
                  'Yoga added to sports database',
                  Icons.sports,
                  AppTheme.info,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String change,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 24),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    change,
                    style: const TextStyle(
                      color: AppTheme.success,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManagementCard(
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityTile(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.1),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Text(
        '2m ago',
        style: TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}

/// Users Management Page
class UsersManagementPage extends StatelessWidget {
  const UsersManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Get.find<AdminController>();

    return Column(
      children: [
        // Search and Filter Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (query) => adminController.searchMembers(query),
                  decoration: InputDecoration(
                    hintText: 'Search users by name or email...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: Obx(() {
                      return adminController.memberSearchQuery.value.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                adminController.searchMembers('');
                              },
                            )
                          : const SizedBox();
                    }),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              PopupMenuButton<String>(
                icon: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.filter_list, color: Colors.white),
                ),
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'all', child: Text('All Members')),
                  const PopupMenuItem(
                    value: 'basic',
                    child: Text('Basic Members'),
                  ),
                  const PopupMenuItem(
                    value: 'premium',
                    child: Text('Premium Members'),
                  ),
                  const PopupMenuItem(value: 'vip', child: Text('VIP Members')),
                ],
                onSelected: (value) {
                  adminController.filterMembersByMembership(value);
                },
              ),
            ],
          ),
        ),

        // Statistics Row
        Obx(
          () => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Text(
                            '${adminController.filteredMembers.length}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Total Users',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Text(
                            '${adminController.newSignups.value}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.success,
                            ),
                          ),
                          const Text(
                            'New This Month',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Users List
        Expanded(
          child: Obx(() {
            final users = adminController.filteredMembers;

            if (adminController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (users.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No users found',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final membershipColors = {
                  'basic': AppTheme.info,
                  'premium': AppTheme.memberColor,
                  'vip': AppTheme.warning,
                };
                final color =
                    membershipColors[user.membershipType] ??
                    AppTheme.memberColor;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.1),
                      child: Text(
                        user.name[0].toUpperCase(),
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(user.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.email),
                        const SizedBox(height: 4),
                        Text(
                          'Goal: ${user.fitnessGoal?.replaceAll('_', ' ') ?? 'Not set'}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            user.membershipType?.toUpperCase() ?? 'BASIC',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: ${user.id.substring(0, 8)}',
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _showUserDetails(context, user);
                    },
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  void _showUserDetails(BuildContext context, User user) {
    final adminController = Get.find<AdminController>();
    final attendance = adminController.getMemberAttendance(user.id);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppTheme.memberColor.withValues(
                        alpha: 0.1,
                      ),
                      child: Text(
                        user.name[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          color: AppTheme.memberColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user.email,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildDetailRow('Phone', user.phoneNumber ?? 'N/A'),
                _buildDetailRow('Gender', user.gender ?? 'N/A'),
                _buildDetailRow(
                  'Membership',
                  user.membershipType?.toUpperCase() ?? 'N/A',
                ),
                _buildDetailRow(
                  'Fitness Goal',
                  user.fitnessGoal?.replaceAll('_', ' ').toUpperCase() ?? 'N/A',
                ),
                _buildDetailRow(
                  'Height',
                  '${user.height?.toStringAsFixed(1) ?? 'N/A'} cm',
                ),
                _buildDetailRow(
                  'Weight',
                  '${user.weight?.toStringAsFixed(1) ?? 'N/A'} kg',
                ),
                const Divider(height: 32),
                const Text(
                  'Attendance Stats',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(
                      'This Month',
                      '${attendance['thisMonth']}',
                      Icons.calendar_today,
                    ),
                    _buildStatItem(
                      'Total',
                      '${attendance['total']}',
                      Icons.check_circle,
                    ),
                    _buildStatItem(
                      'Streak',
                      '${attendance['streak']} days',
                      Icons.local_fire_department,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primary, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}

/// Sports Management Page
class SportsManagementPage extends StatefulWidget {
  const SportsManagementPage({super.key});

  @override
  State<SportsManagementPage> createState() => _SportsManagementPageState();
}

class _SportsManagementPageState extends State<SportsManagementPage> {
  late final SportController sportController;

  @override
  void initState() {
    super.initState();
    // Initialize controller if not exists
    if (!Get.isRegistered<SportController>()) {
      Get.put(SportController());
    }
    sportController = Get.find<SportController>();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search and Filter Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (query) => sportController.searchSports(query),
                      decoration: InputDecoration(
                        hintText: 'Search sports by name or description...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: Obx(() {
                          return sportController.searchQuery.value.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    sportController.searchSports('');
                                  },
                                )
                              : const SizedBox();
                        }),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  PopupMenuButton<String>(
                    icon: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.filter_list, color: Colors.white),
                    ),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'all',
                        child: Text('All Categories'),
                      ),
                      const PopupMenuItem(
                        value: 'Cardio',
                        child: Text('Cardio'),
                      ),
                      const PopupMenuItem(
                        value: 'Strength',
                        child: Text('Strength'),
                      ),
                      const PopupMenuItem(
                        value: 'Flexibility',
                        child: Text('Flexibility'),
                      ),
                      const PopupMenuItem(
                        value: 'Sports',
                        child: Text('Sports'),
                      ),
                    ],
                    onSelected: (value) {
                      sportController.filterByCategory(value);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Statistics Row
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                '${sportController.filteredSports.length}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Total Sports',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                sportController.selectedCategory.value == 'all'
                                    ? 'All'
                                    : sportController.selectedCategory.value,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Text(
                                'Category',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Sports Grid
        Expanded(
          child: Obx(() {
            final sports = sportController.filteredSports;

            if (sportController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (sports.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.sports, size: 64, color: Colors.grey[400]),
                    const SizedBox(height: 16),
                    Text(
                      'No sports found',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemCount: sports.length,
              itemBuilder: (context, index) {
                final sport = sports[index];
                final categoryColors = {
                  'Cardio': const Color(0xFFFF6B6B),
                  'Strength': const Color(0xFF4ECDC4),
                  'Flexibility': const Color(0xFF95E1D3),
                  'Sports': const Color(0xFFFFA07A),
                  'Mixed': AppTheme.primary,
                };
                final color =
                    categoryColors[sport.category] ?? AppTheme.primary;

                final difficultyIcons = {
                  'Beginner': Icons.star_border,
                  'Intermediate': Icons.star_half,
                  'Advanced': Icons.star,
                };

                return Card(
                  child: InkWell(
                    onTap: () => _showSportDetails(context, sport),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getSportIcon(sport.category),
                              size: 36,
                              color: color,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            sport.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sport.category,
                            style: TextStyle(
                              fontSize: 11,
                              color: color,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                difficultyIcons[sport.difficulty] ??
                                    Icons.star_border,
                                size: 14,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                sport.difficulty,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${sport.caloriesPerHour.toInt()} cal/hr',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  IconData _getSportIcon(String category) {
    switch (category) {
      case 'Cardio':
        return Icons.directions_run;
      case 'Strength':
        return Icons.fitness_center;
      case 'Flexibility':
        return Icons.self_improvement;
      case 'Sports':
        return Icons.sports_basketball;
      default:
        return Icons.sports;
    }
  }

  void _showSportDetails(BuildContext context, sport) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getSportIcon(sport.category),
                        size: 32,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sport.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            sport.category,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(sport.description, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 20),
                _buildDetailChip(
                  'Difficulty',
                  sport.difficulty,
                  Icons.bar_chart,
                ),
                const SizedBox(height: 8),
                _buildDetailChip(
                  'Calories',
                  '${sport.caloriesPerHour.toInt()} cal/hr',
                  Icons.local_fire_department,
                ),
                if (sport.muscleGroups.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Muscle Groups',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: sport.muscleGroups
                        .map(
                          (muscle) => Chip(
                            label: Text(
                              muscle,
                              style: const TextStyle(fontSize: 11),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                        )
                        .toList(),
                  ),
                ],
                if (sport.equipment.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Required Equipment',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: sport.equipment
                        .map(
                          (equip) => Chip(
                            label: Text(
                              equip,
                              style: const TextStyle(fontSize: 11),
                            ),
                            avatar: const Icon(Icons.fitness_center, size: 16),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailChip(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.primary),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Nutrition Management Page
class NutritionManagementPage extends StatefulWidget {
  const NutritionManagementPage({super.key});

  @override
  State<NutritionManagementPage> createState() =>
      _NutritionManagementPageState();
}

class _NutritionManagementPageState extends State<NutritionManagementPage> {
  late final NutritionController nutritionController;

  @override
  void initState() {
    super.initState();
    // Initialize controller if not exists
    if (!Get.isRegistered<NutritionController>()) {
      Get.put(NutritionController());
    }
    nutritionController = Get.find<NutritionController>();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search and Filter Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (query) =>
                          nutritionController.searchFoods(query),
                      decoration: InputDecoration(
                        hintText: 'Search food items...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: Obx(() {
                          return nutritionController
                                  .searchQuery
                                  .value
                                  .isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    nutritionController.searchFoods('');
                                  },
                                )
                              : const SizedBox();
                        }),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  PopupMenuButton<String>(
                    icon: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.success,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.filter_list, color: Colors.white),
                    ),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'all',
                        child: Text('All Categories'),
                      ),
                      const PopupMenuItem(
                        value: 'Protein',
                        child: Text('Protein'),
                      ),
                      const PopupMenuItem(value: 'Carbs', child: Text('Carbs')),
                      const PopupMenuItem(value: 'Fats', child: Text('Fats')),
                      const PopupMenuItem(
                        value: 'Vegetables',
                        child: Text('Vegetables'),
                      ),
                      const PopupMenuItem(
                        value: 'Fruits',
                        child: Text('Fruits'),
                      ),
                    ],
                    onSelected: (value) {
                      nutritionController.filterByCategory(value);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Statistics Row
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                '${nutritionController.filteredFoods.length}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Food Items',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                nutritionController.selectedCategory.value ==
                                        'all'
                                    ? 'All'
                                    : nutritionController
                                          .selectedCategory
                                          .value,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.success,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Text(
                                'Category',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Food List
        Expanded(
          child: Obx(() {
            final foods = nutritionController.filteredFoods;

            if (nutritionController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (foods.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.restaurant_menu,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No food items found',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: foods.length,
              itemBuilder: (context, index) {
                final food = foods[index];
                final categoryColors = {
                  'Protein': const Color(0xFFFF6B6B),
                  'Carbs': const Color(0xFFFFD93D),
                  'Fats': const Color(0xFFFFA07A),
                  'Vegetables': const Color(0xFF6BCB77),
                  'Fruits': const Color(0xFFFF8C94),
                  'Dairy': const Color(0xFF95E1D3),
                };
                final color = categoryColors[food.category] ?? AppTheme.success;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.1),
                      child: Icon(
                        _getFoodIcon(food.category),
                        color: color,
                        size: 22,
                      ),
                    ),
                    title: Text(food.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${food.calories.toInt()} cal | ${food.protein.toInt()}g protein',
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Category: ${food.category}',
                          style: TextStyle(
                            fontSize: 11,
                            color: color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${food.servingSize.toInt()}${food.servingUnit}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                    onTap: () => _showFoodDetails(context, food),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  IconData _getFoodIcon(String category) {
    switch (category) {
      case 'Protein':
        return Icons.egg;
      case 'Carbs':
        return Icons.bakery_dining;
      case 'Fats':
        return Icons.oil_barrel;
      case 'Vegetables':
        return Icons.eco;
      case 'Fruits':
        return Icons.apple;
      case 'Dairy':
        return Icons.water_drop;
      default:
        return Icons.restaurant;
    }
  }

  void _showFoodDetails(BuildContext context, food) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.success.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getFoodIcon(food.category),
                        size: 32,
                        color: AppTheme.success,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            food.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            food.category,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Nutrition Facts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      _buildNutrientRow(
                        'Serving Size',
                        '${food.servingSize.toInt()} ${food.servingUnit}',
                      ),
                      const Divider(),
                      _buildNutrientRow(
                        'Calories',
                        '${food.calories.toInt()} kcal',
                        bold: true,
                      ),
                      const Divider(),
                      _buildNutrientRow('Protein', '${food.protein.toInt()}g'),
                      _buildNutrientRow(
                        'Carbohydrates',
                        '${food.carbohydrates.toInt()}g',
                      ),
                      _buildNutrientRow('Fats', '${food.fats.toInt()}g'),
                      _buildNutrientRow('Fiber', '${food.fiber.toInt()}g'),
                      if (food.sugar != null)
                        _buildNutrientRow('Sugar', '${food.sugar!.toInt()}g'),
                      if (food.sodium != null)
                        _buildNutrientRow(
                          'Sodium',
                          '${food.sodium!.toInt()}mg',
                        ),
                    ],
                  ),
                ),
                if (food.isVerified) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified, size: 16, color: AppTheme.success),
                        SizedBox(width: 8),
                        Text(
                          'Verified Food Item',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNutrientRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: bold ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
