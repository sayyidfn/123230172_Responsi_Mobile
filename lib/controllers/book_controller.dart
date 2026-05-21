import 'package:get/get.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';

class BookController extends GetxController {
  var books = <BookModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  void fetchData() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await ApiService().fetchBooks();
      books.assignAll(result);
    } catch (e) {
      errorMessage('Gagal memuat data: $e');
    } finally {
      isLoading(false);
    }
  }
}
