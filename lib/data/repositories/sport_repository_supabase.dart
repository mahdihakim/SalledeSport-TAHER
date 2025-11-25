import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/services/supabase_service.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/sport.dart';
import '../../domain/repositories/sport_repository.dart';

/// Example Supabase implementation of SportRepository
/// This shows how to use the SupabaseService to interact with the database
class SportRepositorySupabase {
  final SupabaseService _supabase = SupabaseService();

  Future<Either<Failure, List<Sport>>> getAllSports() async {
    try {
      final response = await _supabase.getSports();

      final sports = response.map((json) => _sportFromJson(json)).toList();

      return Right(sports);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, Sport>> getSportById(String id) async {
    try {
      final response = await _supabase
          .from(SupabaseConstants.sportsTable)
          .select()
          .eq('id', id)
          .single();

      final sport = _sportFromJson(response);
      return Right(sport);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<Sport>>> getSportsByCategory(
    String category,
  ) async {
    try {
      final response = await _supabase
          .from(SupabaseConstants.sportsTable)
          .select()
          .eq('category', category)
          .eq('is_active', true)
          .order('name');

      final sports = response.map((json) => _sportFromJson(json)).toList();

      return Right(sports);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, Sport>> createSport(Sport sport) async {
    try {
      final sportData = {
        'name': sport.name,
        'description': sport.description,
        'category': sport.category,
        'image_url': sport.imageUrl,
        'calories_per_hour': sport.caloriesPerHour,
        'difficulty': sport.difficulty,
        'muscle_groups': sport.muscleGroups,
        'equipment': sport.equipment,
        'is_active': sport.isActive,
      };

      final response = await _supabase.insert(
        SupabaseConstants.sportsTable,
        sportData,
      );

      final createdSport = _sportFromJson(response.first);
      return Right(createdSport);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, Sport>> updateSport(Sport sport) async {
    try {
      final sportData = {
        'name': sport.name,
        'description': sport.description,
        'category': sport.category,
        'image_url': sport.imageUrl,
        'calories_per_hour': sport.caloriesPerHour,
        'difficulty': sport.difficulty,
        'muscle_groups': sport.muscleGroups,
        'equipment': sport.equipment,
        'is_active': sport.isActive,
      };

      final response = await _supabase.update(
        SupabaseConstants.sportsTable,
        sportData,
        column: 'id',
        value: sport.id,
      );

      final updatedSport = _sportFromJson(response.first);
      return Right(updatedSport);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, void>> deleteSport(String id) async {
    try {
      await _supabase.delete(
        SupabaseConstants.sportsTable,
        column: 'id',
        value: id,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Helper method to convert JSON to Sport entity
  Sport _sportFromJson(Map<String, dynamic> json) {
    return Sport(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      imageUrl: json['image_url'] as String?,
      caloriesPerHour: (json['calories_per_hour'] as num).toDouble(),
      difficulty: json['difficulty'] as String? ?? 'Beginner',
      muscleGroups:
          (json['muscle_groups'] as List?)?.map((e) => e.toString()).toList() ??
          [],
      equipment:
          (json['equipment'] as List?)?.map((e) => e.toString()).toList() ?? [],
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
