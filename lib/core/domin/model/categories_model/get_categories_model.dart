// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

class GetCategoriesModel {
  final int id;
  final String category_name;
  final String category_description;
  final dynamic category_image;
  final bool allow_simulation;
  GetCategoriesModel({
    required this.id,
    required this.category_name,
    required this.category_description,
    required this.category_image,
    required this.allow_simulation,
  });

  GetCategoriesModel copyWith({
    int? id,
    String? category_name,
    String? category_description,
    dynamic category_image,
    bool? allow_simulation,
  }) {
    return GetCategoriesModel(
      id: id ?? this.id,
      category_name: category_name ?? this.category_name,
      category_description: category_description ?? this.category_description,
      category_image: category_image ?? this.category_image,
      allow_simulation: allow_simulation ?? this.allow_simulation,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'category_name': category_name,
      'category_description': category_description,
      'category_image': category_image,
      'allow_simulation': allow_simulation,
    };
  }

  factory GetCategoriesModel.fromMap(Map<String, dynamic> map) {
    return GetCategoriesModel(
      id: map['id'] as int,
      category_name: map['category_name'] as String,
      category_description: map['category_description'] as String,
      category_image: map['category_image'] as dynamic,
      allow_simulation: map['allow_simulation'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory GetCategoriesModel.fromJson(String source) =>
      GetCategoriesModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GetCategoriesModel(id: $id, category_name: $category_name, category_description: $category_description, category_image: $category_image, allow_simulation: $allow_simulation)';
  }

  @override
  bool operator ==(covariant GetCategoriesModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.category_name == category_name &&
        other.category_description == category_description &&
        other.category_image == category_image &&
        other.allow_simulation == allow_simulation;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        category_name.hashCode ^
        category_description.hashCode ^
        category_image.hashCode ^
        allow_simulation.hashCode;
  }
}
