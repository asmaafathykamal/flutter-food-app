class FavoriteModel {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;

  FavoriteModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
  });

  factory FavoriteModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return FavoriteModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      area: json['area'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'category': category,
      'area': area,
    };
  }
}