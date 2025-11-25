import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../domain/entities/workout_programs.dart';
import '../../theme/app_theme.dart';

/// Muscle Building Programs Page - For muscle gain
class MuscleBuildingProgramsPage extends StatelessWidget {
  const MuscleBuildingProgramsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Muscle Building Programs'),
        backgroundColor: AppTheme.success,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Card
          Card(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.success, AppTheme.success.withOpacity(0.7)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.fitness_center, color: Colors.white, size: 48),
                  SizedBox(height: 12),
                  Text(
                    'Muscle Building Programs',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Strength and hypertrophy programs designed for maximum muscle growth',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Beginner Program
          _buildProgramCard(
            context,
            'Beginner Muscle Building',
            'Foundation strength training for beginners',
            'beginner',
            Icons.trending_up,
            AppTheme.success,
            MuscleBuildingProgram.beginnerMuscleGain(
              id: 'preview',
              trainerId: '',
            ),
          ),

          // Intermediate Program
          _buildProgramCard(
            context,
            'Intermediate Hypertrophy',
            'Push-Pull-Legs split for muscle growth',
            'intermediate',
            Icons.fitness_center,
            AppTheme.warning,
            MuscleBuildingProgram.intermediateHypertrophy(
              id: 'preview',
              trainerId: '',
            ),
          ),

          // Advanced Program
          _buildProgramCard(
            context,
            'Advanced Power Building',
            'High-intensity strength and hypertrophy',
            'advanced',
            Icons.flash_on,
            AppTheme.error,
            MuscleBuildingProgram.advancedPowerBuilding(
              id: 'preview',
              trainerId: '',
            ),
          ),

          const SizedBox(height: 20),

          // Benefits Section
          const Text(
            'Program Benefits',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildBenefitTile('Builds lean muscle mass', Icons.fitness_center),
          _buildBenefitTile('Increases strength', Icons.trending_up),
          _buildBenefitTile('Improves muscle definition', Icons.psychology),
          _buildBenefitTile('Boosts metabolism', Icons.speed),
          _buildBenefitTile('Enhances athletic performance', Icons.sports),
          _buildBenefitTile('Progressive overload', Icons.show_chart),
        ],
      ),
    );
  }

  Widget _buildProgramCard(
    BuildContext context,
    String title,
    String description,
    String level,
    IconData icon,
    Color color,
    dynamic program,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => _showProgramDetails(context, program),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Chip(
                    label: Text(level.toUpperCase()),
                    backgroundColor: color.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text('${program.durationWeeks} WEEKS'),
                    backgroundColor: AppTheme.info.withOpacity(0.2),
                    labelStyle: const TextStyle(color: AppTheme.info),
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text('${program.workoutDays} DAYS/WEEK'),
                    backgroundColor: AppTheme.memberColor.withOpacity(0.2),
                    labelStyle: const TextStyle(color: AppTheme.memberColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitTile(String benefit, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppTheme.success),
        title: Text(benefit),
      ),
    );
  }

  void _showProgramDetails(BuildContext context, dynamic program) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                program.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                program.description,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Text(
                'Weekly Schedule',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: program.dailyWorkouts.length,
                  itemBuilder: (context, index) {
                    final day = program.dailyWorkouts[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ExpansionTile(
                        leading: Icon(
                          day.isRestDay ? Icons.hotel : Icons.fitness_center,
                          color: day.isRestDay
                              ? AppTheme.warning
                              : AppTheme.success,
                        ),
                        title: Text(
                          day.day,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          day.isRestDay
                              ? 'Rest Day'
                              : '${day.exercises.length} exercises - ${day.notes ?? ""}',
                        ),
                        children: [
                          if (!day.isRestDay)
                            ...day.exercises.map(
                              (exercise) => ListTile(
                                title: Text(exercise.sportName),
                                subtitle: Text(
                                  '${exercise.sets} sets × ${exercise.reps} reps'
                                  '${exercise.weight != null ? " @ ${exercise.weight}kg" : ""}'
                                  '${exercise.restSeconds != null ? " • ${exercise.restSeconds}s rest" : ""}',
                                ),
                                trailing: exercise.notes != null
                                    ? IconButton(
                                        icon: const Icon(Icons.info_outline),
                                        onPressed: () {
                                          Get.snackbar(
                                            'Exercise Notes',
                                            exercise.notes!,
                                            snackPosition: SnackPosition.BOTTOM,
                                          );
                                        },
                                      )
                                    : null,
                              ),
                            ),
                          if (day.notes != null)
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                'Focus: ${day.notes}',
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
