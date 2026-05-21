// lib/services/hive_service.dart
import 'package:hive_flutter/hive_flutter.dart';
import '../models/spell_model.dart';

class HiveService {
  static const String _favoriteSpellsBox = 'favorite_spells';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(SpellModelAdapter());
    await Hive.openBox<SpellModel>(_favoriteSpellsBox);
  }

  static Box<SpellModel> get _box => Hive.box<SpellModel>(_favoriteSpellsBox);

  static Future<void> addFavorite(SpellModel spell) async {
    await _box.put(spell.index.toString(), spell);
  }

  static Future<void> removeFavorite(int spellIndex) async {
    await _box.delete(spellIndex.toString());
  }

  static bool isFavorite(int spellIndex) {
    return _box.containsKey(spellIndex.toString());
  }

  static List<SpellModel> getFavorites() {
    return _box.values.toList();
  }
}
