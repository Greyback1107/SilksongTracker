class Enemy {
  final String name;
  final String description;
  final String? image;
  final String location_text;
  final List<String> location_images;

  Enemy({
    required this.name,
    required this.description,
    this.image,
    required this.location_text,
    required this.location_images,
  });

  factory Enemy.fromJson(Map<String, dynamic> json) {
    return Enemy(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: (json['image'] != null && json['image'].toString().isNotEmpty)
          ? json['image']
          : null,
      location_text: json['location_text'] ?? '',
      location_images: json['location_images'] != null
          ? List<String>.from(json['location_images'])
          : [],
    );
  }
}
