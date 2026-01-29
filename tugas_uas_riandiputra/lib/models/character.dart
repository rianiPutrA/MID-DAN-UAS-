class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String imageUrl;
  final String location;
  final String origin;
  final String description;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.imageUrl,
    required this.location,
    required this.origin,
    required this.description,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      status: json['status'] ?? 'Available',
      species: json['species'] ?? 'Race Car',
      type: json['type']?.toString() ?? '',
      gender: json['gender'] ?? 'Male',
      imageUrl: json['imageUrl'] ?? json['image'] ?? '',
      location: json['location'] ?? 'Radiator Springs',
      origin: json['origin'] ?? 'Cars Movie',
      description: json['description'] ?? 'Racing car character',
    );
  }
}
