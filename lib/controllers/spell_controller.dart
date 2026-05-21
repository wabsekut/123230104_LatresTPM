// lib/controllers/spell_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

class SpellController extends GetxController {
  final RxList<SpellModel> spells = <SpellModel>[].obs;
  final RxList<SpellModel> favoriteSpells = <SpellModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    loadFavorites();
  }

  Future<void> fetchSpells() async {
    isLoading.value = true;
    error.value = '';
    try {
      final result = await ApiService.getSpells();
      spells.assignAll(result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void loadFavorites() {
    favoriteSpells.assignAll(HiveService.getFavorites());
  }

  bool isFavorite(int spellIndex) => HiveService.isFavorite(spellIndex);

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell.index)) {
      await HiveService.removeFavorite(spell.index);
      favoriteSpells.removeWhere((s) => s.index == spell.index);
      Get.snackbar(
        'Removed',
        '${spell.spell} removed from the fav list!',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } else {
      await HiveService.addFavorite(spell);
      favoriteSpells.add(spell);
      Get.snackbar(
        'Add!',
        '${spell.spell} successfully added in fav list!',
        backgroundColor: const Color(0xFF2D6A4F),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
    spells.refresh();
    favoriteSpells.refresh();
  }

  Future<void> removeFavorite(SpellModel spell) async {
    await HiveService.removeFavorite(spell.index);
    favoriteSpells.removeWhere((s) => s.index == spell.index);
    favoriteSpells.refresh();
    spells.refresh();
    await NotificationService.showDeleteNotification(spellName: spell.spell);
  }
}
