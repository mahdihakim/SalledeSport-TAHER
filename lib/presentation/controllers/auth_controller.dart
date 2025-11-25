import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/supabase_service.dart';

/// Authentication Controller - Supabase Integration
class AuthController extends GetxController {
  final _storage = GetStorage();
  final _supabase = SupabaseService();

  // Observables
  final Rx<String?> currentUserId = Rx<String?>(null);
  final Rx<String?> currentUserEmail = Rx<String?>(null);
  final Rx<String?> currentUserName = Rx<String?>(null);
  final Rx<UserRole?> currentUserRole = Rx<UserRole?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isAuthenticated = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  /// Check if user is already logged in
  void _checkAuthStatus() {
    final userId = _storage.read('userId');
    if (userId != null) {
      currentUserId.value = userId;
      currentUserEmail.value = _storage.read('userEmail');
      currentUserName.value = _storage.read('userName');
      final roleString = _storage.read('userRole');
      currentUserRole.value = _parseRole(roleString);
      isAuthenticated.value = true;
    }
  }

  /// Login with email and password using Supabase
  Future<bool> login(String email, String password, UserRole role) async {
    try {
      isLoading.value = true;

      // Sign in with Supabase
      final response = await _supabase.signIn(email: email, password: password);

      if (response.user != null) {
        final userId = response.user!.id;

        // Get user profile from database
        final profile = await _supabase.getCurrentProfile();

        if (profile != null) {
          final userName = profile['name'] as String? ?? email.split('@')[0];
          final userRole = profile['role'] as String? ?? 'MEMBER';

          // Save to storage
          await _storage.write('userId', userId);
          await _storage.write('userEmail', email);
          await _storage.write('userName', userName);
          await _storage.write('userRole', userRole);

          // Update observables
          currentUserId.value = userId;
          currentUserEmail.value = email;
          currentUserName.value = userName;
          currentUserRole.value = UserRole.fromString(userRole);
          isAuthenticated.value = true;

          return true;
        }
      }
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Login failed: ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Register new user with Supabase
  Future<bool> register(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    try {
      isLoading.value = true;

      // Sign up with Supabase
      final response = await _supabase.signUp(
        email: email,
        password: password,
        userData: {'name': name, 'role': role.value},
      );

      if (response.user != null) {
        final userId = response.user!.id;

        // Create profile in database
        await _supabase.insert(SupabaseConstants.profilesTable, {
          'id': userId,
          'email': email,
          'name': name,
          'role': role.value,
        });

        // Create user record based on role
        if (role == UserRole.member) {
          await _supabase.insert(SupabaseConstants.usersTable, {
            'id': userId,
            'email': email,
            'name': name,
            'role': 'MEMBER',
          });
        } else if (role == UserRole.trainer) {
          await _supabase.insert(SupabaseConstants.trainersTable, {
            'id': userId,
            'email': email,
            'name': name,
            'role': 'TRAINER',
            'is_available': true,
          });
        }

        // Save to storage
        await _storage.write('userId', userId);
        await _storage.write('userEmail', email);
        await _storage.write('userName', name);
        await _storage.write('userRole', role.value);

        currentUserId.value = userId;
        currentUserEmail.value = email;
        currentUserName.value = name;
        currentUserRole.value = role;
        isAuthenticated.value = true;

        return true;
      }
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout from Supabase
  Future<void> logout() async {
    try {
      await _supabase.signOut();
    } catch (e) {
      print('Error signing out: $e');
    }

    await _storage.remove('userId');
    await _storage.remove('userEmail');
    await _storage.remove('userName');
    await _storage.remove('userRole');

    currentUserId.value = null;
    currentUserEmail.value = null;
    currentUserName.value = null;
    currentUserRole.value = null;
    isAuthenticated.value = false;

    Get.offAllNamed('/login');
  }

  /// Parse role string to UserRole enum
  UserRole? _parseRole(String? roleString) {
    if (roleString == null) return null;
    try {
      return UserRole.values.firstWhere(
        (role) => role.toString() == roleString,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get role display name
  String getRoleDisplayName() {
    switch (currentUserRole.value) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.trainer:
        return 'Trainer';
      case UserRole.member:
        return 'Member';
      default:
        return 'User';
    }
  }
}
