import 'package:get/get.dart';
import '../models/user_profile.dart';
import '../data/mock_data.dart';
import '../services/auth_service.dart';

class UserController extends GetxController {
  final currentUser = Rxn<UserProfile>();
  final isAdminMode = false.obs;
  final users = <UserProfile>[].obs; // For admin panel

  @override
  void onInit() {
    super.onInit();
    final authService = Get.find<AuthService>();
    currentUser.bindStream(authService.currentUser.stream);
    users.assignAll(MockData.users);
  }

  void setAdminMode(bool value) {
    isAdminMode.value = value;
  }

  void updateUserRole(String id, String role) {
    final index = users.indexWhere((u) => u.id == id);
    if (index != -1) {
      final user = users[index];
      users[index] = UserProfile(
        id: user.id,
        name: user.name,
        email: user.email,
        role: role,
        joinedDate: user.joinedDate,
        avatar: user.avatar,
        location: user.location,
      );
    }
  }
}
