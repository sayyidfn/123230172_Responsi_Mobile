import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/book_controller.dart';
import '../controllers/main_controller.dart';
import '../controllers/spell_controller.dart';
import '../controllers/profile_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<MainController>(MainController());
    Get.put<BookController>(BookController());
    Get.put<SpellController>(SpellController());
    Get.put<ProfileController>(ProfileController());
  }
}
