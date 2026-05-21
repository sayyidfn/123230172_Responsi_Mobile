import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      // Tunggu frame pertama selesai agar GetX routing sudah siap
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed('/main');
      });
    }
  }

  void login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Gagal",
        "Username dan Password tidak boleh kosong!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
    if (username.length < 5) {
      Get.snackbar(
        "Gagal",
        "Username harus minimal 5 karakter!",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    // Password adalah NIM lengkap
    if (password != "123230172") {
      Get.snackbar(
        "Gagal",
        "Password salah! Gunakan NIM Anda.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('username', username);

      Get.offAllNamed('/main');
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan sistem.");
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed('/login');
  }
}
