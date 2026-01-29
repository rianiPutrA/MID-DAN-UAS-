import 'package:flutter/material.dart';
import 'package:pertemuan_12/pages/character_page.dart';
import 'package:pertemuan_12/pages/character_detail_page.dart';
import 'package:pertemuan_12/models/character.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luxury Sports Cars',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CharacterPage(),
        '/character-detail': (context) {
          final character =
              ModalRoute.of(context)!.settings.arguments as Character;
          return CharacterDetailPage(character: character);
        },
      },
    );
  }
}
