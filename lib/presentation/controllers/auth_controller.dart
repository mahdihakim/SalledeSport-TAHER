import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_constants.dart';

/// Authentication Controller
class AuthController extends GetxController {
  final _storage = GetStorage();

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

  /// Login with email and password
  Future<bool> login(String email, String password, UserRole role) async {
    try {
      isLoading.value = true;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock authentication logic
      if (password.length >= 6) {
        // Generate mock user data
        final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
        final userName = email.split('@')[0];

        // Save to storage
        await _storage.write('userId', userId);
        await _storage.write('userEmail', email);
        await _storage.write('userName', userName);
        await _storage.write('userRole', role.toString());

        // Update observables
        currentUserId.value = userId;
        currentUserEmail.value = email;
        currentUserName.value = userName;
        currentUserRole.value = role;
        isAuthenticated.value = true;

        return true;
      }
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Register new user
  Future<bool> register(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    try {
      isLoading.value = true;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock registration
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';

      await _storage.write('userId', userId);
      await _storage.write('userEmail', email);
      await _storage.write('userName', name);
      await _storage.write('userRole', role.toString());

      currentUserId.value = userId;
      currentUserEmail.value = email;
      currentUserName.value = name;
      currentUserRole.value = role;
      isAuthenticated.value = true;

      return true;
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout
  Future<void> logout() async {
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
