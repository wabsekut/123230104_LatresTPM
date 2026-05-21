// lib/views/character_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';
import '../controllers/spell_controller.dart';

class CharacterView extends StatelessWidget {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    final CharacterController characterCtrl = Get.put(CharacterController());
    // Ensure SpellController is ready for the Spells tab
    Get.put(SpellController());
    final AuthController authCtrl = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Characters',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1B4332),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => authCtrl.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (characterCtrl.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2D6A4F)),
          );
        }
        if (characterCtrl.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 12),
                Text('Gagal memuat karakter: ${characterCtrl.error.value}'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: characterCtrl.fetchCharacters,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: characterCtrl.fetchCharacters,
          color: const Color(0xFF2D6A4F),
          child: ListView.builder(
            itemCount: characterCtrl.characters.length,
            itemBuilder: (context, index) {
              final character = characterCtrl.characters[index];
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    imageUrl: character.image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                    placeholder: (context2, url) => Container(
                      width: 48,
                      height: 48,
                      color: Colors.grey[300],
                      child: const Icon(Icons.person, color: Colors.grey),
                    ),
                    errorWidget: (context2, url, error) => Container(
                      width: 48,
                      height: 48,
                      color: Colors.grey[300],
                      child: const Icon(Icons.person, color: Colors.grey),
                    ),
                  ),
                ),
                title: Text(
                  character.fullName,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14),
                ),
                subtitle: Text(
                  character.interpretedBy,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                onTap: () => characterCtrl.selectCharacter(character),
              );
            },
          ),
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF1B4332),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) Get.toNamed('/spells');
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
