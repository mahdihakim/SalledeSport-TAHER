import '../../domain/entities/sport.dart';
import '../../domain/repositories/sport_repository.dart';

/// Complete mock sport repository with real data
class SportRepositoryImpl implements SportRepository {
  final List<Sport> _sports = [
    Sport(
      id: '1',
      name: 'Bench Press',
      description: 'Classic chest exercise for upper body strength',
      category: 'Strength',
      caloriesPerHour: 220,
      difficulty: 'Intermediate',
      muscleGroups: ['Chest', 'Triceps', 'Shoulders'],
      equipment: ['Barbell', 'Bench'],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '2',
      name: 'Running',
      description: 'Cardio exercise for endurance and fat loss',
      category: 'Cardio',
      caloriesPerHour: 600,
      difficulty: 'Beginner',
      muscleGroups: ['Legs', 'Core'],
      equipment: [],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '3',
      name: 'Squats',
      description: 'Lower body compound movement',
      category: 'Strength',
      caloriesPerHour: 250,
      difficulty: 'Intermediate',
      muscleGroups: ['Quads', 'Glutes', 'Hamstrings'],
      equipment: ['Barbell', 'Rack'],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '4',
      name: 'Yoga',
      description: 'Flexibility and mindfulness practice',
      category: 'Flexibility',
      caloriesPerHour: 180,
      difficulty: 'Beginner',
      muscleGroups: ['Full Body'],
      equipment: ['Yoga Mat'],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '5',
      name: 'Cycling',
      description: 'Low-impact cardio workout',
      category: 'Cardio',
      caloriesPerHour: 450,
      difficulty: 'Beginner',
      muscleGroups: ['Legs', 'Core'],
      equipment: ['Bike'],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '6',
      name: 'Deadlift',
      description: 'Full body strength exercise',
      category: 'Strength',
      caloriesPerHour: 280,
      difficulty: 'Advanced',
      muscleGroups: ['Back', 'Legs', 'Core'],
      equipment: ['Barbell'],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '7',
      name: 'Swimming',
      description: 'Full body cardio in water',
      category: 'Cardio',
      caloriesPerHour: 500,
      difficulty: 'Intermediate',
      muscleGroups: ['Full Body'],
      equipment: [],
      createdAt: DateTime.now(),
    ),
    Sport(
      id: '8',
      name: 'Pull-ups',
      description: 'Upper body pulling exercise',
      category: 'Strength',
      caloriesPerHour: 240,
      difficulty: 'Intermediate',
      muscleGroups: ['Back', 'Biceps'],
      equipment: ['Pull-up Bar'],
      createdAt: DateTime.now(),
    ),
  ];

  @override
  Future<List<Sport>> getAllSports() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_sports);
  }

  @override
  Future<Sport?> getSportById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _sports.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Sport>> getSportsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _sports.where((s) => s.category == category).toList();
  }

  @override
  Future<List<Sport>> searchSports(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final q = query.toLowerCase();
    return _sports
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.description.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Future<Sport> createSport(Sport sport) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newSport = Sport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: sport.name,
      description: sport.description,
      category: sport.category,
      caloriesPerHour: sport.caloriesPerHour,
      difficulty: sport.difficulty,
      muscleGroups: sport.muscleGroups,
      equipment: sport.equipment,
      createdAt: DateTime.now(),
    );
    _sports.add(newSport);
    return newSport;
  }

  @override
  Future<Sport> updateSport(Sport sport) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _sports.indexWhere((s) => s.id == sport.id);
    if (index != -1) {
      _sports[index] = sport;
      return sport;
    }
    throw Exception('Sport not found');
  }

  @override
  Future<void> deleteSport(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _sports.removeWhere((s) => s.id == id);
  }

  @override
  Future<List<String>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _sports.map((s) => s.category).toSet().toList()..sort();
  }
}
