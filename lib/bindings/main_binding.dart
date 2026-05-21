import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/book_controller.dart';
import '../controllers/main_controller.dart';
import '../controllers/spell_controller.dart';
import '../controllers/profile_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Gunakan Get.put (bukan lazyPut) agar semua controller langsung aktif
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<MainController>(MainController());
    Get.put<BookController>(BookController());
    Get.put<SpellController>(SpellController());
    Get.put<ProfileController>(ProfileController());
  }
}
