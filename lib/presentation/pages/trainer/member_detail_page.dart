import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/trainer_controller.dart';
import '../../../domain/entities/user.dart';
import '../../theme/app_theme.dart';

/// Member Detail Page - Complete member profile management for trainers
class MemberDetailPage extends StatelessWidget {
  final String memberId;

  const MemberDetailPage({super.key, required this.memberId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TrainerController>();
    final member = controller.getMemberById(memberId);

    if (member == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Member Not Found')),
        body: const Center(child: Text('Member not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(member.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showEditDialog(context, controller, member),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppTheme.trainerColor,
                      child: Text(
                        member.name[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            member.email,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.memberColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  member.membershipType?.toUpperCase() ??
                                      'BASIC',
                                  style: TextStyle(
                                    color: AppTheme.memberColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Physical Stats
            const Text(
              'Physical Stats',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Height',
                    '${member.height?.toStringAsFixed(0) ?? '--'}cm',
                    Icons.height,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Weight',
                    '${member.weight?.toStringAsFixed(1) ?? '--'}kg',
                    Icons.monitor_weight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'BMI',
                    member.bmi?.toStringAsFixed(1) ?? '--',
                    Icons.accessibility_new,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Age',
                    '${member.age ?? '--'}',
                    Icons.cake,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Goals & Targets
            const Text(
              'Goals & Targets',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.flag, color: AppTheme.warning),
                title: const Text('Monthly Goal'),
                subtitle: Text(member.monthlyGoal ?? 'No goal set'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () =>
                      _editMonthlyGoal(context, controller, member),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.water_drop, color: AppTheme.info),
                title: const Text('Daily Water Goal'),
                subtitle: Text(
                  '${member.dailyWaterGoal?.toStringAsFixed(1) ?? '2.5'}L per day',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editWaterGoal(context, controller, member),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.fitness_center,
                  color: AppTheme.success,
                ),
                title: const Text('Fitness Goal'),
                subtitle: Text(
                  member.fitnessGoal?.replaceAll('_', ' ').toUpperCase() ??
                      'Not set',
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Assigned Programs
            const Text(
              'Assigned Programs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_today,
                  color: AppTheme.trainerColor,
                ),
                title: const Text('Weekly Workout Plan'),
                subtitle: Text(member.weeklyWorkoutPlanId ?? 'None assigned'),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () =>
                      _showWorkoutPlanSelector(context, controller, member),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.restaurant, color: AppTheme.success),
                title: const Text('Weekly Nutrition Plan'),
                subtitle: Text(member.weeklyNutritionPlanId ?? 'None assigned'),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () =>
                      _showNutritionPlanSelector(context, controller, member),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.star, color: AppTheme.warning),
                title: const Text('Special Program'),
                subtitle: Text(
                  _getSpecialProgramName(member.specialProgramType),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () =>
                      _showSpecialProgramSelector(context, controller, member),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: AppTheme.trainerColor),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  String _getSpecialProgramName(String? programType) {
    switch (programType) {
      case 'cardio_weight_loss':
        return 'Cardio Weight Loss Program';
      case 'muscle_building':
        return 'Muscle Building Program';
      default:
        return 'None assigned';
    }
  }

  void _showEditDialog(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    final heightController = TextEditingController(
      text: member.height?.toString() ?? '',
    );
    final weightController = TextEditingController(
      text: member.weight?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Physical Data'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: heightController,
              decoration: const InputDecoration(labelText: 'Height (cm)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: weightController,
              decoration: const InputDecoration(labelText: 'Weight (kg)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              controller.updateMemberPhysicalData(
                member.id,
                height: double.tryParse(heightController.text),
                weight: double.tryParse(weightController.text),
              );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _editMonthlyGoal(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    final goalController = TextEditingController(
      text: member.monthlyGoal ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Monthly Goal'),
        content: TextField(
          controller: goalController,
          decoration: const InputDecoration(labelText: 'Monthly Goal'),
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              controller.updateMemberPhysicalData(
                member.id,
                monthlyGoal: goalController.text,
              );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _editWaterGoal(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    final waterController = TextEditingController(
      text: member.dailyWaterGoal?.toString() ?? '2.5',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Water Goal'),
        content: TextField(
          controller: waterController,
          decoration: const InputDecoration(
            labelText: 'Daily Water Goal (Liters)',
          ),
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              controller.updateMemberPhysicalData(
                member.id,
                dailyWaterGoal: double.tryParse(waterController.text),
              );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showWorkoutPlanSelector(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Workout Plan'),
        content: SizedBox(
          width: double.maxFinite,
          child: Obx(
            () => ListView.builder(
              shrinkWrap: true,
              itemCount: controller.workoutPlans.length,
              itemBuilder: (context, index) {
                final plan = controller.workoutPlans[index];
                return ListTile(
                  title: Text(plan.name),
                  subtitle: Text(
                    '${plan.difficultyLevel} • ${plan.durationWeeks} weeks',
                  ),
                  onTap: () {
                    controller.assignWeeklyWorkout(member.id, plan.id);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showNutritionPlanSelector(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Nutrition Plan'),
        content: SizedBox(
          width: double.maxFinite,
          child: Obx(
            () => ListView.builder(
              shrinkWrap: true,
              itemCount: controller.nutritionPlans.length,
              itemBuilder: (context, index) {
                final plan = controller.nutritionPlans[index];
                return ListTile(
                  title: Text(plan.name),
                  subtitle: Text('${plan.dailyCalories} kcal/day'),
                  onTap: () {
                    controller.assignWeeklyNutrition(member.id, plan.id);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showSpecialProgramSelector(
    BuildContext context,
    TrainerController controller,
    User member,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Special Program'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.directions_run, color: AppTheme.error),
              title: const Text('Cardio Weight Loss'),
              subtitle: const Text('For members wanting to lose weight'),
              onTap: () {
                controller.assignSpecialProgram(
                  member.id,
                  'cardio_weight_loss',
                );
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.fitness_center,
                color: AppTheme.success,
              ),
              title: const Text('Muscle Building'),
              subtitle: const Text('For members wanting to gain muscle'),
              onTap: () {
                controller.assignSpecialProgram(member.id, 'muscle_building');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.clear),
              title: const Text('None'),
              subtitle: const Text('Remove special program'),
              onTap: () {
                controller.assignSpecialProgram(member.id, '');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
