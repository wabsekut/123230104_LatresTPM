// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'services/hive_service.dart';
import 'services/notification_service.dart';
import 'bindings/initial_binding.dart';
import 'views/login_view.dart';
import 'views/character_view.dart';
import 'views/character_detail_view.dart';
import 'views/spells_view.dart';
import 'views/favorite_spells_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  await NotificationService.init();
  runApp(const HarryPotterApp());
}

class HarryPotterApp extends StatelessWidget {
  const HarryPotterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D6A4F),
          primary: const Color(0xFF2D6A4F),
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B4332),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
      initialBinding: InitialBinding(),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginView()),
        GetPage(name: '/characters', page: () => const CharacterView()),
        GetPage(name: '/character-detail', page: () => const CharacterDetailView()),
        GetPage(name: '/spells', page: () => const SpellsView()),
        GetPage(name: '/favorite-spells', page: () => const FavoriteSpellsView()),
      ],
    );
  }
}
