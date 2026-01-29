import 'package:flutter/material.dart';
import 'package:pertemuan_12/models/character.dart';
import 'package:pertemuan_12/services/character_service.dart';

class CharacterDetailPage extends StatefulWidget {
  final Character character;

  const CharacterDetailPage({super.key, required this.character});

  @override
  State<CharacterDetailPage> createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  late CharacterService characterService;
  bool isLoading = false;
  Character? characterDetail;

  @override
  void initState() {
    super.initState();
    characterService = CharacterService();
    _loadCharacterDetail();
  }

  Future<void> _loadCharacterDetail() async {
    setState(() {
      isLoading = true;
    });

    try {
      final detail = await characterService.getCharacterDetail(
        widget.character.id,
      );
      setState(() {
        characterDetail = detail;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // Jika gagal load detail dari API, gunakan data yang ada
      characterDetail = widget.character;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'available':
        return Colors.green;
      case 'limited edition':
        return Colors.orange;
      case 'track ready':
        return Colors.red;
      case 'in production':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "Unknown",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final character = characterDetail ?? widget.character;

    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Gambar karakter
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: Image.network(
                      character.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.directions_car,
                                  color: Colors.blue,
                                  size: 80,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Gambar tidak dapat dimuat',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child:
                                CircularProgressIndicator(color: Colors.blue),
                          ),
                        );
                      },
                    ),
                  ),

                  // Status badge
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Chip(
                      backgroundColor: _getStatusColor(character.status),
                      label: Text(
                        character.status.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // Informasi karakter
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow("Species", character.species),
                        _buildInfoRow("Gender", character.gender),
                        _buildInfoRow("Type", character.type),
                        _buildInfoRow("Origin", character.origin),
                        _buildInfoRow("Location", character.location),

                        // Description
                        const SizedBox(height: 16),
                        const Text(
                          "Description",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.red,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          character.description,
                          style: const TextStyle(fontSize: 16),
                        ),

                        // Divider
                        const Divider(height: 40),

                        // ID Karakter
                        Center(
                          child: Text(
                            "ID: ${character.id}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
