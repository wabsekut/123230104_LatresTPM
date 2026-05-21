// lib/services/api_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';
import '../models/spell_model.dart';

class ApiService {
  static const String _baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  static final http.Client _client = http.Client();

  static Future<List<CharacterModel>> getCharacters() async {
    try {
      final response = await _client
          .get(
            Uri.parse('$_baseUrl/characters'),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((j) => CharacterModel.fromJson(j)).toList();
      }
      throw Exception('Status: ${response.statusCode}');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet');
    } on HttpException {
      throw Exception('HTTP error terjadi');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<List<SpellModel>> getSpells() async {
    try {
      final response = await _client
          .get(
            Uri.parse('$_baseUrl/spells'),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((j) => SpellModel.fromJson(j)).toList();
      }
      throw Exception('Status: ${response.statusCode}');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet');
    } on HttpException {
      throw Exception('HTTP error terjadi');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
