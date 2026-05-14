import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static const String validPassword = '123230150';

  final RxString username = ''.obs;
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;

  static const String _keyUsername = 'username';
  static const String _keyIsLoggedIn = 'is_logged_in';

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString(_keyUsername) ?? '';
    final loggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;

    if (loggedIn && savedUsername.isNotEmpty) {
      username.value = savedUsername;
      isLoggedIn.value = true;
    }
  }

  Future<bool> login(String inputUsername, String inputPassword) async {
    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    if (inputUsername.trim().isEmpty) {
      isLoading.value = false;
      Get.snackbar('Error', 'Username tidak boleh kosong',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }

    if (inputPassword != validPassword) {
      isLoading.value = false;
      Get.snackbar('Error', 'Password salah! Password harus NIM kamu.',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, inputUsername.trim());
    await prefs.setBool(_keyIsLoggedIn, true);

    username.value = inputUsername.trim();
    isLoggedIn.value = true;
    isLoading.value = false;

    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUsername);
    await prefs.setBool(_keyIsLoggedIn, false);

    username.value = '';
    isLoggedIn.value = false;

    Get.offAllNamed('/login');
  }
}
