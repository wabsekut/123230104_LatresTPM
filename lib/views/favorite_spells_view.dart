// lib/views/favorite_spells_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';

class FavoriteSpellsView extends StatelessWidget {
  const FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController spellCtrl = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite Spell',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1B4332),
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (spellCtrl.favoriteSpells.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Belum ada favorite spell',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  'Pergi ke Spells dan tap ♥ untuk menambahkan',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: spellCtrl.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = spellCtrl.favoriteSpells[index];
            return ListTile(
              leading: spell.image.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        spell.image,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (context2, error, stackTrace) => Container(
                          width: 48,
                          height: 48,
                          color: Colors.grey[300],
                          child: const Icon(Icons.auto_fix_high,
                              color: Colors.grey),
                        ),
                      ),
                    )
                  : Container(
                      width: 48,
                      height: 48,
                      color: Colors.grey[300],
                      child:
                          const Icon(Icons.auto_fix_high, color: Colors.grey),
                    ),
              title: Text(
                spell.spell,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              subtitle: Text(
                spell.use,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  Get.defaultDialog(
                    title: 'Hapus Favorite',
                    middleText: 'Hapus "${spell.spell}" dari favorit?',
                    textConfirm: 'Hapus',
                    textCancel: 'Batal',
                    confirmTextColor: Colors.white,
                    buttonColor: Colors.red,
                    onConfirm: () {
                      Get.back();
                      spellCtrl.removeFavorite(spell);
                    },
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
