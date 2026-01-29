import 'package:flutter/material.dart';
import 'package:pertemuan_12/models/character.dart';
import 'package:pertemuan_12/services/character_service.dart';
import 'package:pertemuan_12/widgets/character_card.dart';

class CharacterPage extends StatefulWidget {
  const CharacterPage({super.key});

  @override
  State<CharacterPage> createState() => _CharacterPageState();
}

class _CharacterPageState extends State<CharacterPage> {
  final CharacterService characterService = CharacterService();
  bool isLoading = true;
  String errorMessage = "";
  List<Character> characters = [];

  Future<void> getCharacter() async {
    try {
      characters = await characterService.getCharacter();
      errorMessage = "";
    } catch (e) {
      errorMessage = 'Gagal mengambil data karakter: $e';
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCharacter();
  }

  Future<void> _refreshData() async {
    setState(() {
      isLoading = true;
    });
    await getCharacter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Luxury Sports Cars'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.blue),
                  SizedBox(height: 16),
                  Text(
                    'Loading luxury sports cars...',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          : errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          errorMessage,
                          textAlign: TextAlign.center,
                          style:
                              const TextStyle(fontSize: 16, color: Colors.red),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _refreshData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : characters.isEmpty
                  ? const Center(
                      child: Text('No sports cars found'),
                    )
                  : RefreshIndicator(
                      onRefresh: _refreshData,
                      color: Colors.blue,
                      child: ListView.builder(
                        itemCount: characters.length,
                        itemBuilder: (context, index) {
                          return CharacterCard(character: characters[index]);
                        },
                      ),
                    ),
    );
  }
}
