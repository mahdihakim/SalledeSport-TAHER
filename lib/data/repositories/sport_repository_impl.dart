import '../../domain/entities/sport.dart';
import '../../domain/repositories/sport_repository.dart';

/// Mock implementation of SportRepository
class SportRepositoryImpl implements SportRepository {
  // Mock data storage
  final List<Sport> _sports = [
    Sport(
      id: '1',
      name: 'Bench Press',
      category: 'Strength',
      description:
          'Upper body pushing exercise targeting chest, triceps, and shoulders',
      caloriesPerHour: 220,
      difficulty: 'Intermediate',
      muscleGroups: ['Chest', 'Triceps', 'Shoulders'],
      equipment: ['Barbell', 'Bench'],
      imageUrl: 'https://example.com/bench.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '2',
      name: 'Running',
      category: 'Cardio',
      description: 'High-intensity cardiovascular exercise',
      caloriesPerHour: 600,
      difficulty: 'Beginner',
      muscleGroups: ['Legs', 'Core'],
      equipment: [],
      imageUrl: 'https://example.com/running.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '3',
      name: 'Squats',
      category: 'Strength',
      description: 'Lower body compound exercise',
      caloriesPerHour: 250,
      difficulty: 'Intermediate',
      muscleGroups: ['Quads', 'Glutes', 'Hamstrings'],
      equipment: ['Barbell', 'Rack'],
      imageUrl: 'https://example.com/squats.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '4',
      name: 'Deadlift',
      category: 'Strength',
      description: 'Full body compound movement',
      caloriesPerHour: 280,
      difficulty: 'Advanced',
      muscleGroups: ['Back', 'Legs', 'Core'],
      equipment: ['Barbell'],
      imageUrl: 'https://example.com/deadlift.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '5',
      name: 'Cycling',
      category: 'Cardio',
      description: 'Low-impact cardio workout',
      caloriesPerHour: 450,
      difficulty: 'Beginner',
      muscleGroups: ['Legs', 'Core'],
      equipment: ['Bike'],
      imageUrl: 'https://example.com/cycling.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '6',
      name: 'Pull-ups',
      category: 'Strength',
      description: 'Upper body pulling exercise',
      caloriesPerHour: 240,
      difficulty: 'Intermediate',
      muscleGroups: ['Back', 'Biceps'],
      equipment: ['Pull-up Bar'],
      imageUrl: 'https://example.com/pullups.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '7',
      name: 'Yoga',
      category: 'Flexibility',
      description: 'Mind-body flexibility practice',
      caloriesPerHour: 180,
      difficulty: 'Beginner',
      muscleGroups: ['Full Body'],
      equipment: ['Yoga Mat'],
      imageUrl: 'https://example.com/yoga.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '8',
      name: 'Boxing',
      category: 'Cardio',
      description: 'High-intensity combat sport',
      caloriesPerHour: 700,
      difficulty: 'Intermediate',
      muscleGroups: ['Arms', 'Core', 'Legs'],
      equipment: ['Gloves', 'Bag'],
      imageUrl: 'https://example.com/boxing.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '9',
      name: 'Swimming',
      category: 'Cardio',
      description: 'Full body water exercise',
      caloriesPerHour: 500,
      difficulty: 'Intermediate',
      muscleGroups: ['Full Body'],
      equipment: [],
      imageUrl: 'https://example.com/swimming.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
    Sport(
      id: '10',
      name: 'Plank',
      category: 'Core',
      description: 'Isometric core strengthening',
      caloriesPerHour: 150,
      difficulty: 'Beginner',
      muscleGroups: ['Core', 'Shoulders'],
      equipment: [],
      imageUrl: 'https://example.com/plank.jpg',
      createdAt: DateTime(2024, 1, 1),
    ),
  ];

  @override
  Future<List<Sport>> getAllSports() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_sports);
  }

  @override
  Future<Sport?> getSportById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _sports.firstWhere((sport) => sport.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Sport>> getSportsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _sports.where((sport) => sport.category == category).toList();
  }

  @override
  Future<List<Sport>> searchSports(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final lowerQuery = query.toLowerCase();
    return _sports.where((sport) {
      return sport.name.toLowerCase().contains(lowerQuery) ||
          sport.description.toLowerCase().contains(lowerQuery) ||
          sport.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  @override
  Future<Sport> createSport(Sport sport) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newSport = Sport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: sport.name,
      category: sport.category,
      description: sport.description,
      caloriesPerHour: sport.caloriesPerHour,
      difficulty: sport.difficulty,
      muscleGroups: sport.muscleGroups,
      equipment: sport.equipment,
      imageUrl: sport.imageUrl,
      createdAt: DateTime.now(),
    );
    _sports.add(newSport);
    return newSport;
  }

  @override
  Future<Sport> updateSport(Sport sport) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _sports.indexWhere((s) => s.id == sport.id);
    if (index != -1) {
      _sports[index] = sport;
      return sport;
    }
    throw Exception('Sport not found');
  }

  @override
  Future<void> deleteSport(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _sports.removeWhere((sport) => sport.id == id);
  }

  @override
  Future<List<String>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final categories = _sports.map((sport) => sport.category).toSet().toList();
    categories.sort();
    return categories;
  }
}
