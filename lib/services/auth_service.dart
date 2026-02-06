import 'package:get/get.dart';
import '../models/user_profile.dart';

class AuthService extends GetxService {
  final Rx<UserProfile?> currentUser = Rx<UserProfile?>(null);
  final RxBool isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Simulate checking local storage
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    // Simulate delay
    await Future.delayed(const Duration(milliseconds: 500));
    // For now, we start logged out.
    // In a real app, we would check shared preferences or secure storage.
    isLoggedIn.value = false;
  }

  Future<bool> login(String email, String password) async {
    // Mock login
    await Future.delayed(const Duration(seconds: 1));
    if (password == 'password') {
      currentUser.value = UserProfile(
        id: 'user_1',
        name: 'Demo User',
        email: email,
        role: 'user',
        joinedDate: DateTime.now().toIso8601String(),
        avatar: 'https://i.pravatar.cc/150?u=user_1',
        location: 'New York, USA',
      );
      isLoggedIn.value = true;
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    // Mock registration
    await Future.delayed(const Duration(seconds: 1));
    currentUser.value = UserProfile(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      role: 'user',
      joinedDate: DateTime.now().toIso8601String(),
      avatar: 'https://i.pravatar.cc/150?u=$email',
      location: 'Unknown',
    );
    isLoggedIn.value = true;
    return true;
  }

  void logout() {
    currentUser.value = null;
    isLoggedIn.value = false;
  }
}
