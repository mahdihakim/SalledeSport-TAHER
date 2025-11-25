import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/trainer_controller.dart';
import 'member_detail_page.dart';
import 'cardio_programs_page.dart';
import 'muscle_building_programs_page.dart';

/// Trainer Dashboard - Main hub for gym trainers
class TrainerDashboard extends StatefulWidget {
  const TrainerDashboard({super.key});

  @override
  State<TrainerDashboard> createState() => _TrainerDashboardState();
}

class _TrainerDashboardState extends State<TrainerDashboard> {
  final _authController = Get.find<AuthController>();
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const TrainerHomePage(),
    const ClientsPage(),
    const PlansPage(),
    const AnalyticsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trainer Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                enabled: false,
                child: ListTile(
                  leading: const Icon(Icons.fitness_center),
                  title: Text(
                    _authController.currentUserName.value ?? 'Trainer',
                  ),
                  subtitle: Text(_authController.currentUserEmail.value ?? ''),
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'profile',
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                ),
              ),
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
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Clients',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description),
            label: 'Plans',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics),
            label: 'Analytics',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1 || _selectedIndex == 2
          ? FloatingActionButton.extended(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: Text(_selectedIndex == 1 ? 'Add Client' : 'Create Plan'),
            )
          : null,
    );
  }
}

/// Trainer Home Page
class TrainerHomePage extends StatelessWidget {
  const TrainerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.find<TrainerController>();

    return Obx(
      () => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome Card
          Card(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.trainerGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome Back, Trainer!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You have ${_controller.todaySessionsCount.value} sessions scheduled today',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Stats Overview
          const Text(
            'Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Active\nClients',
                  '${_controller.totalMembers.value}',
                  Icons.people,
                  AppTheme.trainerColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Sessions\nToday',
                  '${_controller.todaySessionsCount.value}',
                  Icons.event,
                  AppTheme.info,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Plans\nCreated',
                  '${_controller.plansCreated.value}',
                  Icons.description,
                  AppTheme.success,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Rating',
                  '${_controller.rating.value}',
                  Icons.star,
                  AppTheme.warning,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Today's Schedule
          const Text(
            'Today\'s Schedule',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildSessionCard(
            'John Doe',
            '09:00 - 10:00',
            'Upper Body Strength',
            AppTheme.trainerColor,
          ),
          _buildSessionCard(
            'Jane Smith',
            '14:00 - 15:00',
            'HIIT Training',
            AppTheme.error,
          ),
          _buildSessionCard(
            'Mike Johnson',
            '17:00 - 18:00',
            'Core & Cardio',
            AppTheme.success,
          ),
          const SizedBox(height: 20),

          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionCard(
                  'Create Plan',
                  Icons.add_circle_outline,
                  AppTheme.trainerColor,
                  () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionCard(
                  'View Schedule',
                  Icons.calendar_today,
                  AppTheme.info,
                  () {},
                ),
              ),
            ],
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
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(
    String client,
    String time,
    String type,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(Icons.person, color: color),
        ),
        title: Text(client),
        subtitle: Text('$time\n$type'),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.more_vert),
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _buildActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clients Management Page
class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TrainerController>();

    return Column(
      children: [
        // Statistics Header
        Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(
            () => Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: AppTheme.memberColor.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                '${controller.totalMembers.value}',
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.memberColor,
                                ),
                              ),
                              const Text('Total Members'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        color: AppTheme.error.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                '${controller.getCardioMemberCount()}',
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.error,
                                ),
                              ),
                              const Text('Cardio Program'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        color: AppTheme.success.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                '${controller.getMuscleBuildingMemberCount()}',
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.success,
                                ),
                              ),
                              const Text('Muscle Building'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search members...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: Obx(
            () => ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.members.length,
              itemBuilder: (context, index) {
                final member = controller.members[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.trainerColor.withOpacity(0.1),
                      child: Text(
                        member.name[0].toUpperCase(),
                        style: const TextStyle(
                          color: AppTheme.trainerColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(member.name),
                    subtitle: Text(
                      '${member.fitnessGoal?.replaceAll('_', ' ').toUpperCase() ?? "No goal"} • BMI: ${member.bmi?.toStringAsFixed(1) ?? "--"}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (member.specialProgramType != null)
                          Icon(
                            member.specialProgramType == 'cardio_weight_loss'
                                ? Icons.directions_run
                                : Icons.fitness_center,
                            color:
                                member.specialProgramType ==
                                    'cardio_weight_loss'
                                ? AppTheme.error
                                : AppTheme.success,
                            size: 20,
                          ),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                    onTap: () {
                      Get.to(() => MemberDetailPage(memberId: member.id));
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Plans Management Page
class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Workout Plans'),
              Tab(text: 'Nutrition Plans'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [_buildWorkoutPlans(), _buildNutritionPlans()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutPlans() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 12,
      itemBuilder: (context, index) {
        final plans = [
          {
            'name': 'Beginner Strength',
            'weeks': 4,
            'days': 3,
            'color': AppTheme.success,
          },
          {
            'name': 'Intermediate Hypertrophy',
            'weeks': 8,
            'days': 5,
            'color': AppTheme.warning,
          },
          {
            'name': 'Advanced HIIT',
            'weeks': 6,
            'days': 4,
            'color': AppTheme.error,
          },
          {
            'name': 'Weight Loss Program',
            'weeks': 12,
            'days': 6,
            'color': AppTheme.trainerColor,
          },
        ];
        final plan = plans[index % plans.length];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: (plan['color'] as Color).withValues(alpha: 0.1),
              child: Icon(Icons.fitness_center, color: plan['color'] as Color),
            ),
            title: Text(plan['name'] as String),
            subtitle: Text(
              '${plan['weeks']} weeks • ${plan['days']} days/week',
            ),
            trailing: PopupMenuButton<String>(
              itemBuilder: (context) => const [
                PopupMenuItem<String>(value: 'edit', child: Text('Edit Plan')),
                PopupMenuItem<String>(
                  value: 'duplicate',
                  child: Text('Duplicate'),
                ),
                PopupMenuItem<String>(
                  value: 'assign',
                  child: Text('Assign to Client'),
                ),
                PopupMenuItem<String>(value: 'delete', child: Text('Delete')),
              ],
              onSelected: (value) {},
            ),
          ),
        );
      },
    );
  }

  Widget _buildNutritionPlans() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        final plans = [
          {
            'name': 'Weight Loss - 1800 kcal',
            'protein': 140,
            'carbs': 180,
            'fats': 60,
          },
          {
            'name': 'Muscle Gain - 3000 kcal',
            'protein': 200,
            'carbs': 350,
            'fats': 100,
          },
          {
            'name': 'Maintenance - 2400 kcal',
            'protein': 150,
            'carbs': 250,
            'fats': 80,
          },
          {
            'name': 'Cutting - 2000 kcal',
            'protein': 170,
            'carbs': 150,
            'fats': 70,
          },
        ];
        final plan = plans[index % plans.length];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppTheme.success.withValues(alpha: 0.1),
              child: const Icon(Icons.restaurant_menu, color: AppTheme.success),
            ),
            title: Text(plan['name'] as String),
            subtitle: Text(
              'P: ${plan['protein']}g • C: ${plan['carbs']}g • F: ${plan['fats']}g',
            ),
            trailing: PopupMenuButton<String>(
              itemBuilder: (context) => const [
                PopupMenuItem<String>(value: 'edit', child: Text('Edit Plan')),
                PopupMenuItem<String>(
                  value: 'duplicate',
                  child: Text('Duplicate'),
                ),
                PopupMenuItem<String>(
                  value: 'assign',
                  child: Text('Assign to Client'),
                ),
                PopupMenuItem<String>(value: 'delete', child: Text('Delete')),
              ],
              onSelected: (value) {},
            ),
          ),
        );
      },
    );
  }
}

/// Analytics Page
class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Client Analytics',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        // Overall Stats
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'This Month',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetric(
                      'Sessions',
                      '76',
                      Icons.event,
                      AppTheme.trainerColor,
                    ),
                    _buildMetric(
                      'Revenue',
                      '\$3,800',
                      Icons.attach_money,
                      AppTheme.success,
                    ),
                    _buildMetric(
                      'New Clients',
                      '5',
                      Icons.person_add,
                      AppTheme.info,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Client Progress Chart
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Client Progress Overview',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppTheme.trainerColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text('Progress Chart Coming Soon'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Top Performers
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Top Performers This Week',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildPerformerTile(
                  'John Doe',
                  '100%',
                  'Attendance',
                  AppTheme.success,
                ),
                _buildPerformerTile(
                  'Jane Smith',
                  '15 kg',
                  'Weight Lost',
                  AppTheme.error,
                ),
                _buildPerformerTile(
                  'Mike Johnson',
                  '25 kg',
                  'Strength Gain',
                  AppTheme.trainerColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetric(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildPerformerTile(
    String name,
    String value,
    String metric,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(Icons.person, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  metric,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
