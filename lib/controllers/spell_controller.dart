import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';

class SpellController extends GetxController {
  var spells = <SpellModel>[].obs;
  var favoriteSpells = <SpellModel>[].obs;
  var isLoading = true.obs;
  var isBoxReady = false.obs;
  Box<SpellModel>? _favBox;
  String _username = 'default';

  @override
  void onInit() {
    super.onInit();
    _initFavBox();
  }

  Future<void> _initFavBox() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _username = prefs.getString('username') ?? 'default';

    final boxName = 'spellBox_$_username';
    if (!Hive.isBoxOpen(boxName)) {
      await Hive.openBox<SpellModel>(boxName);
    }
    _favBox = Hive.box<SpellModel>(boxName);
    isBoxReady.value = true;

    loadFavorites();
    fetchSpells();
  }

  void fetchSpells() async {
    try {
      isLoading(true);
      final result = await ApiService().fetchSpells();
      spells.assignAll(result);
    } catch (e) {
      spells.clear();
    } finally {
      isLoading(false);
    }
  }

  void loadFavorites() {
    if (_favBox == null) return;
    favoriteSpells.assignAll(_favBox!.values.toList());
  }

  void toggleFavorite(SpellModel spell) {
    if (_favBox == null) return;
    if (_favBox!.containsKey(spell.name)) {
      _favBox!.delete(spell.name);
      NotificationService.showNotification(
        "Spell Dihapus",
        "${spell.name} dihapus dari favorit",
      );
    } else {
      _favBox!.put(spell.name, spell);
    }
    loadFavorites();
  }
}
