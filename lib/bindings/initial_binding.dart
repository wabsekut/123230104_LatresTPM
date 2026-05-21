// lib/bindings/initial_binding.dart
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';
import '../controllers/spell_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.lazyPut<CharacterController>(() => CharacterController());
    Get.lazyPut<SpellController>(() => SpellController());
  }
}
