class Materium {
  final int id;
  final String name;
  final String? image;
  final String details;
  final String howToGet;
  final String? mapImage;
  bool found;

  Materium({
    required this.id,
    required this.name,
    this.image,
    required this.details,
    required this.howToGet,
    this.mapImage,
    this.found = false,
  });

  factory Materium.fromJson(Map<String, dynamic> json) {
    return Materium(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Sin nombre',
      image: json['image'],
      details: json['details'] ?? 'Sin detalles',
      howToGet: json['howToGet'] ?? 'Sin información',
      mapImage: json['mapImage'],
      found: json['found'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'details': details,
      'howToGet': howToGet,
      'mapImage': mapImage,
      'found': found,
    };
  }

  Materium copyWith({
    int? id,
    String? name,
    String? image,
    String? details,
    String? howToGet,
    String? mapImage,
    bool? found,
  }) {
    return Materium(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      details: details ?? this.details,
      howToGet: howToGet ?? this.howToGet,
      mapImage: mapImage ?? this.mapImage,
      found: found ?? this.found,
    );
  }
}