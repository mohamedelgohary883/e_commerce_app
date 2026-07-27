class CategoryModel {
  final String? id;
  final String? name;
  final String? description;
  final String? coverPictureUrl;

  CategoryModel({this.id, this.name, this.description, this.coverPictureUrl});

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'] as String?,
    name: json['name'] as String?,
    description: json['description'] as String?,
    coverPictureUrl: json['coverPictureUrl'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'coverPictureUrl': coverPictureUrl,
  };
}
