// lib/controllers/character_controller.dart
import 'package:get/get.dart';
import '../models/character_model.dart';
import '../services/api_service.dart';

class CharacterController extends GetxController {
  final RxList<CharacterModel> characters = <CharacterModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final Rxn<CharacterModel> selectedCharacter = Rxn<CharacterModel>();

  @override
  void onInit() {
    super.onInit();
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    isLoading.value = true;
    error.value = '';
    try {
      final result = await ApiService.getCharacters();
      characters.assignAll(result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void selectCharacter(CharacterModel character) {
    selectedCharacter.value = character;
    Get.toNamed('/character-detail');
  }
}
