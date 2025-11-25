import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../constants/app_constants.dart';

/// Supabase service - centralized access to Supabase client
class SupabaseService {
  // Singleton pattern
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  /// Get Supabase client instance
  SupabaseClient get client => Supabase.instance.client;

  /// Get current user
  User? get currentUser => client.auth.currentUser;

  /// Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  /// Get current user ID
  String? get currentUserId => currentUser?.id;

  /// Get current user email
  String? get currentUserEmail => currentUser?.email;

  // ============================================
  // AUTH METHODS
  // ============================================

  /// Sign up with email and password
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    Map<String, dynamic>? userData,
  }) async {
    return await client.auth.signUp(
      email: email,
      password: password,
      data: userData,
    );
  }

  /// Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out
  Future<void> signOut() async {
    await client.auth.signOut();
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    await client.auth.resetPasswordForEmail(email);
  }

  /// Update user password
  Future<UserResponse> updatePassword(String newPassword) async {
    return await client.auth.updateUser(UserAttributes(password: newPassword));
  }

  // ============================================
  // DATABASE QUERY HELPERS
  // ============================================

  /// Get data from a table
  SupabaseQueryBuilder from(String table) {
    return client.from(table);
  }

  /// Insert data into a table
  Future<List<Map<String, dynamic>>> insert(
    String table,
    Map<String, dynamic> data,
  ) async {
    return await client.from(table).insert(data).select();
  }

  /// Insert multiple rows
  Future<List<Map<String, dynamic>>> insertMany(
    String table,
    List<Map<String, dynamic>> data,
  ) async {
    return await client.from(table).insert(data).select();
  }

  /// Update data in a table
  Future<List<Map<String, dynamic>>> update(
    String table,
    Map<String, dynamic> data, {
    required String column,
    required dynamic value,
  }) async {
    return await client.from(table).update(data).eq(column, value).select();
  }

  /// Delete data from a table
  Future<void> delete(
    String table, {
    required String column,
    required dynamic value,
  }) async {
    await client.from(table).delete().eq(column, value);
  }

  /// Execute a stored procedure/function
  Future<dynamic> rpc(
    String functionName, {
    Map<String, dynamic>? params,
  }) async {
    return await client.rpc(functionName, params: params);
  }

  // ============================================
  // PROFILE METHODS
  // ============================================

  /// Get current user profile
  Future<Map<String, dynamic>?> getCurrentProfile() async {
    if (currentUserId == null) return null;

    final response = await client
        .from(SupabaseConstants.profilesTable)
        .select()
        .eq('id', currentUserId!)
        .maybeSingle();

    return response;
  }

  /// Get user by ID
  Future<Map<String, dynamic>?> getUserById(String userId) async {
    final response = await client
        .from(SupabaseConstants.usersTable)
        .select()
        .eq('id', userId)
        .maybeSingle();

    return response;
  }

  /// Get trainer by ID
  Future<Map<String, dynamic>?> getTrainerById(String trainerId) async {
    final response = await client
        .from(SupabaseConstants.trainersTable)
        .select()
        .eq('id', trainerId)
        .maybeSingle();

    return response;
  }

  // ============================================
  // SPORTS & EXERCISES
  // ============================================

  /// Get all sports
  Future<List<Map<String, dynamic>>> getSports() async {
    return await client
        .from(SupabaseConstants.sportsTable)
        .select()
        .eq('is_active', true)
        .order('name');
  }

  /// Get all exercises
  Future<List<Map<String, dynamic>>> getExercises() async {
    return await client
        .from(SupabaseConstants.exercisesTable)
        .select()
        .order('name');
  }

  /// Get exercises by muscle group
  Future<List<Map<String, dynamic>>> getExercisesByMuscleGroup(
    String muscleGroup,
  ) async {
    return await client
        .from(SupabaseConstants.exercisesTable)
        .select()
        .eq('muscle_group', muscleGroup)
        .order('name');
  }

  // ============================================
  // WORKOUTS
  // ============================================

  /// Get workout with exercises
  Future<Map<String, dynamic>?> getWorkoutWithExercises(
    String workoutId,
  ) async {
    final workout = await client
        .from(SupabaseConstants.workoutsTable)
        .select('''
          *,
          workout_exercises:${SupabaseConstants.workoutExercisesTable}(
            *,
            exercise:${SupabaseConstants.exercisesTable}(*)
          )
        ''')
        .eq('id', workoutId)
        .maybeSingle();

    return workout;
  }

  /// Get all workouts
  Future<List<Map<String, dynamic>>> getWorkouts() async {
    return await client
        .from(SupabaseConstants.workoutsTable)
        .select()
        .order('created_at', ascending: false);
  }

  // ============================================
  // TRAINING PLANS
  // ============================================

  /// Get training plans for a user
  Future<List<Map<String, dynamic>>> getUserTrainingPlans(String userId) async {
    return await client
        .from(SupabaseConstants.trainingPlansTable)
        .select('''
          *,
          plan_workouts:${SupabaseConstants.planWorkoutsTable}(
            *,
            workout:${SupabaseConstants.workoutsTable}(*)
          )
        ''')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
  }

  /// Get training plans created by a trainer
  Future<List<Map<String, dynamic>>> getTrainerPlans(String trainerId) async {
    return await client
        .from(SupabaseConstants.trainingPlansTable)
        .select()
        .eq('trainer_id', trainerId)
        .order('created_at', ascending: false);
  }

  // ============================================
  // WEEKLY WORKOUT PLANS
  // ============================================

  /// Get weekly workout plan with daily workouts
  Future<Map<String, dynamic>?> getWeeklyPlanWithWorkouts(String planId) async {
    final plan = await client
        .from(SupabaseConstants.weeklyWorkoutPlansTable)
        .select('''
          *,
          daily_workouts:${SupabaseConstants.dailyWorkoutsTable}(
            *,
            exercises:${SupabaseConstants.dailyWorkoutExercisesTable}(
              *,
              sport:${SupabaseConstants.sportsTable}(*)
            )
          )
        ''')
        .eq('id', planId)
        .maybeSingle();

    return plan;
  }

  /// Get weekly plans for a member
  Future<List<Map<String, dynamic>>> getMemberWeeklyPlans(
    String memberId,
  ) async {
    return await client
        .from(SupabaseConstants.weeklyWorkoutPlansTable)
        .select()
        .eq('member_id', memberId)
        .eq('is_active', true)
        .order('created_at', ascending: false);
  }

  // ============================================
  // NUTRITION
  // ============================================

  /// Get all foods
  Future<List<Map<String, dynamic>>> getFoods() async {
    return await client
        .from(SupabaseConstants.foodsTable)
        .select()
        .order('name');
  }

  /// Search foods by name
  Future<List<Map<String, dynamic>>> searchFoods(String query) async {
    return await client
        .from(SupabaseConstants.foodsTable)
        .select()
        .ilike('name', '%$query%')
        .order('name');
  }

  /// Get nutrition plans for a user
  Future<List<Map<String, dynamic>>> getUserNutritionPlans(
    String userId,
  ) async {
    return await client
        .from(SupabaseConstants.nutritionPlansTable)
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
  }

  /// Get meals for a user on a specific date
  Future<List<Map<String, dynamic>>> getUserMealsByDate(
    String userId,
    DateTime date,
  ) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return await client
        .from(SupabaseConstants.mealsTable)
        .select('''
          *,
          meal_items:${SupabaseConstants.mealItemsTable}(
            *,
            food:${SupabaseConstants.foodsTable}(*)
          )
        ''')
        .eq('user_id', userId)
        .gte('date_time', startOfDay.toIso8601String())
        .lt('date_time', endOfDay.toIso8601String())
        .order('date_time');
  }

  /// Get user activities (workouts) for a specific date
  Future<List<Map<String, dynamic>>> getUserActivitiesByDate(
    String userId,
    DateTime date,
  ) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return await client
        .from('user_activities')
        .select()
        .eq('user_id', userId)
        .gte('activity_date', startOfDay.toIso8601String())
        .lt('activity_date', endOfDay.toIso8601String())
        .order('activity_date');
  }

  // ============================================
  // TRAINERS
  // ============================================

  /// Get all available trainers
  Future<List<Map<String, dynamic>>> getAvailableTrainers() async {
    return await client
        .from(SupabaseConstants.trainersTable)
        .select()
        .eq('is_available', true)
        .order('rating', ascending: false);
  }

  /// Get trainer's clients
  Future<List<Map<String, dynamic>>> getTrainerClients(String trainerId) async {
    return await client
        .from(SupabaseConstants.usersTable)
        .select()
        .eq('trainer_id', trainerId)
        .order('name');
  }

  // ============================================
  // REALTIME SUBSCRIPTIONS
  // ============================================

  /// Subscribe to table changes
  RealtimeChannel subscribeToTable(
    String table, {
    required void Function(PostgresChangePayload) onInsert,
    void Function(PostgresChangePayload)? onUpdate,
    void Function(PostgresChangePayload)? onDelete,
  }) {
    final channel = client.channel('public:$table');

    channel.onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: table,
      callback: onInsert,
    );

    if (onUpdate != null) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.update,
        schema: 'public',
        table: table,
        callback: onUpdate,
      );
    }

    if (onDelete != null) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.delete,
        schema: 'public',
        table: table,
        callback: onDelete,
      );
    }

    channel.subscribe();
    return channel;
  }

  /// Unsubscribe from a channel
  Future<void> unsubscribe(RealtimeChannel channel) async {
    await client.removeChannel(channel);
  }

  // ============================================
  // STORAGE (for images/files)
  // ============================================

  /// Upload file to Supabase Storage
  Future<String> uploadFile({
    required String bucket,
    required String path,
    required List<int> fileBytes,
    String? contentType,
  }) async {
    final data = Uint8List.fromList(fileBytes);
    await client.storage
        .from(bucket)
        .uploadBinary(
          path,
          data,
          fileOptions: FileOptions(contentType: contentType),
        );

    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Get public URL for a file
  String getPublicUrl(String bucket, String path) {
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Delete file from storage
  Future<void> deleteFile(String bucket, String path) async {
    await client.storage.from(bucket).remove([path]);
  }
}

// Global getter for easy access
SupabaseService get supabase => SupabaseService();
