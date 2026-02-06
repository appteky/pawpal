import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../viewmodels/auth_controller.dart';
import '../viewmodels/home_controller.dart';
import '../viewmodels/pet_controller.dart';
import '../viewmodels/service_controller.dart';
import '../viewmodels/store_controller.dart';
import '../viewmodels/community_controller.dart';
import '../viewmodels/user_controller.dart';
import '../viewmodels/theme_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService());
    Get.put(AuthController());
    Get.put(ThemeController());
    Get.put(UserController());
    Get.put(HomeController());
    Get.put(PetController());
    Get.put(ServiceController());
    Get.put(StoreController());
    Get.put(CommunityController());
  }
}
