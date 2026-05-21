// lib/views/spells_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController spellCtrl = Get.find<SpellController>();
    final AuthController authCtrl = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Harry Potter Spells Gallery',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: const Color(0xFF1B4332),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorite Spells',
            onPressed: () => Get.toNamed('/favorite-spells'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => authCtrl.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (spellCtrl.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2D6A4F)),
          );
        }
        if (spellCtrl.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 12),
                Text('Gagal memuat spell: ${spellCtrl.error.value}'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: spellCtrl.fetchSpells,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        // Akses favoriteSpells di sini agar Obx melacak perubahannya
        final favorites = spellCtrl.favoriteSpells;

        return RefreshIndicator(
          onRefresh: spellCtrl.fetchSpells,
          color: const Color(0xFF2D6A4F),
          child: ListView.builder(
            itemCount: spellCtrl.spells.length,
            itemBuilder: (context, index) {
              final spell = spellCtrl.spells[index];
              // Cek favorit langsung dari list (reaktif karena dalam Obx)
              final isFav = favorites.any((s) => s.index == spell.index);

              return ListTile(
                leading: spell.image.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(
                          spell.image,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (context2, error, stackTrace) =>
                              Container(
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
                        child: const Icon(Icons.auto_fix_high,
                            color: Colors.grey),
                      ),
                title: Text(
                  spell.spell,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14),
                ),
                subtitle: Text(
                  spell.use,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                  ),
                  onPressed: () => spellCtrl.toggleFavorite(spell),
                ),
              );
            },
          ),
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF1B4332),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) Get.back();
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.people), label: 'Characters'),
          BottomNavigationBarItem(
              icon: Icon(Icons.auto_fix_high), label: 'Spells'),
        ],
      ),
    );
  }
}
