// lib/views/character_detail_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/character_controller.dart';

class CharacterDetailView extends StatelessWidget {
  const CharacterDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final CharacterController ctrl = Get.find<CharacterController>();

    return Obx(() {
      final character = ctrl.selectedCharacter.value;
      if (character == null) {
        return const Scaffold(
          body: Center(child: Text('Tidak ada karakter dipilih')),
        );
      }

      return Scaffold(
        appBar: AppBar(
          title: Text(character.fullName),
          backgroundColor: const Color(0xFF1B4332),
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              if (character.image.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: character.image,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                  placeholder: (context2, url) => Container(
                    height: 300,
                    color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context2, url, error) => Container(
                    height: 300,
                    color: Colors.grey[300],
                    child: const Icon(Icons.person, size: 100),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row('Full Name', character.fullName),
                    _row('Nickname', character.nickname),
                    _row('Hogwarts House', character.hogwartsHouse),
                    _row('Interpreted By', character.interpretedBy),
                    _row('Birthdate', character.birthdate.isEmpty ? '-' : character.birthdate),
                    if (character.children.isNotEmpty)
                      _row('Children', character.children.join(', ')),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _row(String label, String value) {
    if (value.isEmpty || value == '-') return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B4332),
                fontSize: 14,
              ),
            ),
          ),
          const Text(': '),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
