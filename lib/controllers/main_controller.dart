import 'package:get/get.dart';

class MainController extends GetxController {
  // Menyimpan posisi tab yang sedang aktif (0 = Home, 1 = Favorite, 2 = Profile)
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}
