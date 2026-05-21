import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    username.value =
        prefs.getString('username') ?? 'User'; // Menampilkan nama username
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Hapus sesi
    Get.offAllNamed('/login'); // Kembali ke login
  }
}
