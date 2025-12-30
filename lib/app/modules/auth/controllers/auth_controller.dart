import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final supabase = Supabase.instance.client;

  var isLoading = false.obs;

  // LOGIN
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('is_logged_in', true);

        Get.offAllNamed('/home');
      }
    } catch (e) {
      Get.snackbar('Login gagal', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // REGISTER
  Future<void> register(String email, String password) async {
    try {
      isLoading.value = true;

      final response = await supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        Get.snackbar('Berhasil', 'Akun berhasil dibuat, silakan login');
        Get.offNamed('/login');
      }
    } catch (e) {
      Get.snackbar('Register gagal', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await supabase.auth.signOut();

    Get.offAllNamed('/login');
  }
}
