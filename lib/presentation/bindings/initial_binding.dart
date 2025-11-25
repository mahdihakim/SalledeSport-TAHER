import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../core/network/network_info.dart';
import '../controllers/auth_controller.dart';
import '../controllers/member_controller.dart';
import '../controllers/trainer_controller.dart';
import '../controllers/admin_controller.dart';

/// Initial binding - Sets up core dependencies that are needed throughout the app
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Network
    Get.lazyPut<Connectivity>(() => Connectivity());
    Get.lazyPut<NetworkInfo>(() => NetworkInfoImpl(Get.find()));

    // Authentication
    Get.put(AuthController(), permanent: true);

    // Role-based Controllers (lazy loaded when needed)
    Get.lazyPut<MemberController>(() => MemberController());
    Get.lazyPut<TrainerController>(() => TrainerController());
    Get.lazyPut<AdminController>(() => AdminController());
  }
}
