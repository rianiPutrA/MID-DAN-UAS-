import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pertemuan_12/models/character.dart';

class CharacterService {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com/users";

  // Mapping data ke mobil sport dunia nyata dengan gambar yang sesuai
  final Map<int, Map<String, String>> _sportsCarMapping = {
    1: {
      'name': 'Ferrari F8 Tributo',
      'species': 'Sports Car',
      'type': 'V8 Twin-Turbo',
      'location': 'Maranello, Italy',
      'origin': 'Ferrari (2019)',
      'imageUrl':
          'https://images.unsplash.com/photo-1583121274602-3e2820c69888?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Ferrari F8 Tributo is a mid-engine sports car produced by Ferrari. It features a 3.9L twin-turbocharged V8 engine producing 710 horsepower.',
    },
    2: {
      'name': 'Lamborghini Huracán',
      'species': 'Supercar',
      'type': 'V10 Naturally Aspirated',
      'location': 'Sant\'Agata Bolognese, Italy',
      'origin': 'Lamborghini (2014)',
      'imageUrl':
          'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Lamborghini Huracán is a sports car manufactured by Lamborghini, replacing the Gallardo. It features a 5.2L V10 engine.',
    },
    3: {
      'name': 'BMW M4 Competition',
      'species': 'Sports Coupe',
      'type': 'I6 Twin-Turbo',
      'location': 'Munich, Germany',
      'origin': 'BMW M GmbH (2020)',
      'imageUrl':
          'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=400&h=300&fit=crop&crop=center',
      'description':
          'The BMW M4 Competition is a high-performance version of the BMW 4 Series coupe with a 3.0L twin-turbocharged inline-6 engine.',
    },
    4: {
      'name': 'Porsche 911 Turbo S',
      'species': 'Sports Car',
      'type': 'H6 Twin-Turbo',
      'location': 'Stuttgart, Germany',
      'origin': 'Porsche (2020)',
      'imageUrl':
          'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Porsche 911 Turbo S is the flagship variant of the 911 lineup, featuring a 3.8L twin-turbocharged flat-six engine producing 640 horsepower.',
    },
    5: {
      'name': 'McLaren 720S',
      'species': 'Supercar',
      'type': 'V8 Twin-Turbo',
      'location': 'Woking, England',
      'origin': 'McLaren Automotive (2017)',
      'imageUrl':
          'https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=400&h=300&fit=crop&crop=center',
      'description':
          'The McLaren 720S is a sports car designed and manufactured by McLaren Automotive. It features a 4.0L twin-turbocharged V8 engine.',
    },
    6: {
      'name': 'Audi R8 V10 Plus',
      'species': 'Supercar',
      'type': 'V10 Naturally Aspirated',
      'location': 'Ingolstadt, Germany',
      'origin': 'Audi Sport (2015)',
      'imageUrl':
          'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Audi R8 V10 Plus is a high-performance sports car with a 5.2L naturally aspirated V10 engine producing 610 horsepower.',
    },
    7: {
      'name': 'Mercedes-AMG GT R',
      'species': 'Sports Car',
      'type': 'V8 Twin-Turbo',
      'location': 'Affalterbach, Germany',
      'origin': 'Mercedes-AMG (2016)',
      'imageUrl':
          'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Mercedes-AMG GT R is a track-focused sports car featuring a 4.0L twin-turbocharged V8 engine with 577 horsepower.',
    },
    8: {
      'name': 'Nissan GT-R Nismo',
      'species': 'Sports Car',
      'type': 'V6 Twin-Turbo',
      'location': 'Yokohama, Japan',
      'origin': 'Nissan (2014)',
      'imageUrl':
          'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Nissan GT-R Nismo is the high-performance variant of the GT-R, featuring a 3.8L twin-turbocharged V6 engine with 600 horsepower.',
    },
    9: {
      'name': 'Chevrolet Corvette Z06',
      'species': 'Sports Car',
      'type': 'V8 Supercharged',
      'location': 'Detroit, USA',
      'origin': 'Chevrolet (2015)',
      'imageUrl':
          'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Chevrolet Corvette Z06 is a high-performance variant of the Corvette featuring a 6.2L supercharged V8 engine with 650 horsepower.',
    },
    10: {
      'name': 'Aston Martin Vantage',
      'species': 'Grand Tourer',
      'type': 'V8 Twin-Turbo',
      'location': 'Gaydon, England',
      'origin': 'Aston Martin (2018)',
      'imageUrl':
          'https://images.unsplash.com/photo-1580273916550-e323be2ae537?w=400&h=300&fit=crop&crop=center',
      'description':
          'The Aston Martin Vantage is a British grand tourer featuring a 4.0L twin-turbocharged V8 engine with 503 horsepower.',
    },
  };

  Future<List<Character>> getCharacter() async {
    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);

        return jsonData.take(10).map((userData) {
          final int id = userData['id'] ?? 1;
          final carData = _sportsCarMapping[id] ?? _sportsCarMapping[1]!;

          return Character(
            id: id,
            name: carData['name']!,
            status: _getCarStatus(id),
            species: carData['species']!,
            type: carData['type']!,
            gender: 'Unisex', // Mobil tidak memiliki gender
            imageUrl: carData['imageUrl']!, // Gambar mobil yang sesuai
            location: carData['location']!,
            origin: carData['origin']!,
            description: carData['description']!,
          );
        }).toList();
      } else {
        throw Exception('Failed to load cars: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback ke data statis jika API gagal
      return _getFallbackCars();
    }
  }

  Future<Character> getCharacterDetail(int id) async {
    try {
      final response = await http.get(
        Uri.parse("$_baseUrl/$id"),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final carData = _sportsCarMapping[id] ?? _sportsCarMapping[1]!;

        return Character(
          id: id,
          name: carData['name']!,
          status: _getCarStatus(id),
          species: carData['species']!,
          type: carData['type']!,
          gender: 'Unisex',
          imageUrl: carData['imageUrl']!, // Gambar mobil yang sesuai
          location: carData['location']!,
          origin: carData['origin']!,
          description: carData['description']!,
        );
      } else {
        throw Exception('Failed to load car detail: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback ke data statis
      return _getFallbackCars().firstWhere(
        (car) => car.id == id,
        orElse: () => _getFallbackCars()[0],
      );
    }
  }

  String _getCarStatus(int id) {
    // Status berdasarkan tipe mobil
    switch (id) {
      case 1:
      case 2:
      case 5:
        return 'Available'; // Supercar
      case 4:
      case 6:
        return 'Limited Edition'; // Edisi terbatas
      case 7:
      case 8:
      case 9:
        return 'Track Ready'; // Siap balap
      default:
        return 'In Production'; // Masih produksi
    }
  }

  List<Character> _getFallbackCars() {
    return _sportsCarMapping.entries.map((entry) {
      final id = entry.key;
      final data = entry.value;

      return Character(
        id: id,
        name: data['name']!,
        status: _getCarStatus(id),
        species: data['species']!,
        type: data['type']!,
        gender: 'Unisex',
        imageUrl: data['imageUrl']!, // Gambar mobil yang sesuai
        location: data['location']!,
        origin: data['origin']!,
        description: data['description']!,
      );
    }).toList();
  }
}
