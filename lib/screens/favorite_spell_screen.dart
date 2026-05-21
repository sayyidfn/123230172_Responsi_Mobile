import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../services/notification_service.dart';

class FavoriteSpellScreen extends GetView<SpellController> {
  const FavoriteSpellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Favorite Spell",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: Obx(() {
        if (controller.favoriteSpells.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada spell favorit.",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          );
        }
        return ListView.separated(
          itemCount: controller.favoriteSpells.length,
          separatorBuilder: (ctx, i) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final spell = controller.favoriteSpells[index];
            return ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              title: Text(
                spell.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                spell.description,
                style:
                    const TextStyle(fontSize: 12, color: Colors.black54),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.redAccent, size: 22),
                onPressed: () async {
                  await NotificationService.showNotification(
                    "Spell Dihapus",
                    "${spell.name} dihapus dari favorit",
                  );
                  controller.toggleFavorite(spell);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
