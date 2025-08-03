// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

AiSearchResponse aiSearchResponseFromJson(String str) =>
    AiSearchResponse.fromJson(json.decode(str));

class AiSearchResponse {
  final List<SearchResult> results;

  AiSearchResponse({required this.results});

  factory AiSearchResponse.fromJson(Map<String, dynamic> json) =>
      AiSearchResponse(
        results: List<SearchResult>.from(
            json["results"].map((x) => SearchResult.fromJson(x))),
      );
}

class SearchResult {
  final String filename;
  final double score;
  final String imageBase64;

  SearchResult(
      {required this.filename, required this.score, required this.imageBase64});

  factory SearchResult.fromJson(Map<String, dynamic> json) => SearchResult(
      filename: json["filename"],
      score: json["score"]?.toDouble(),
      imageBase64: json["image_base64"]);
}

class AiModel {
  final dynamic sofa_image;
  final dynamic pillow_image;
  AiModel({
    required this.sofa_image,
    required this.pillow_image,
  });
  Map<String, dynamic> toMultipartData() {
    return {
      'sofa_image': sofa_image,
      'pillow_image': pillow_image,
    };
  }

  AiModel copyWith({
    dynamic sofa_image,
    dynamic pillow_image,
  }) {
    return AiModel(
      sofa_image: sofa_image ?? this.sofa_image,
      pillow_image: pillow_image ?? this.pillow_image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sofa_image': sofa_image,
      'pillow_image': pillow_image,
    };
  }

  factory AiModel.fromMap(Map<String, dynamic> map) {
    return AiModel(
      sofa_image: map['sofa_image'] as dynamic,
      pillow_image: map['pillow_image'] as dynamic,
    );
  }

  String toJson() => json.encode(toMap());

  factory AiModel.fromJson(String source) =>
      AiModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'AiModel(sofa_image: $sofa_image, pillow_image: $pillow_image)';

  @override
  bool operator ==(covariant AiModel other) {
    if (identical(this, other)) return true;

    return other.sofa_image == sofa_image && other.pillow_image == pillow_image;
  }

  @override
  int get hashCode => sofa_image.hashCode ^ pillow_image.hashCode;
}

class VaseTableModel {
  dynamic table_image;
  dynamic vase_image;
  VaseTableModel({
    required this.table_image,
    required this.vase_image,
  });
  Map<String, dynamic> toMultipartData() {
    return {
      'table_image': table_image,
      'vase_image': vase_image,
    };
  }

  VaseTableModel copyWith({
    dynamic table_image,
    dynamic vase_image,
  }) {
    return VaseTableModel(
      table_image: table_image ?? this.table_image,
      vase_image: vase_image ?? this.vase_image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'table_image': table_image,
      'vase_image': vase_image,
    };
  }

  factory VaseTableModel.fromMap(Map<String, dynamic> map) {
    return VaseTableModel(
      table_image: map['table_image'] as dynamic,
      vase_image: map['vase_image'] as dynamic,
    );
  }

  String toJson() => json.encode(toMap());

  factory VaseTableModel.fromJson(String source) =>
      VaseTableModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'VaseTableModel(table_image: $table_image, vase_image: $vase_image)';

  @override
  bool operator ==(covariant VaseTableModel other) {
    if (identical(this, other)) return true;

    return other.table_image == table_image && other.vase_image == vase_image;
  }

  @override
  int get hashCode => table_image.hashCode ^ vase_image.hashCode;
}
