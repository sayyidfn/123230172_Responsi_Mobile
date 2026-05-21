import 'package:get/get.dart';
import '../bindings/auth_binding.dart';
import '../bindings/main_binding.dart';
import '../screens/login_screen.dart';
import '../screens/main_screen.dart';
import '../screens/book_screen.dart';
import '../screens/detail_book_screen.dart';
import '../screens/spell_screen.dart';
import '../screens/favorite_spell_screen.dart';
import '../screens/profile_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static const INITIAL = Routes.LOGIN;

  static final pages = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.BOOK,
      page: () => const BookScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.DETAIL_BOOK,
      page: () => const DetailBookScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.SPELL,
      page: () => const SpellScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.FAVORITE_SPELL,
      page: () => const FavoriteSpellScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileScreen(),
      binding: MainBinding(),
    ),
  ];
}
