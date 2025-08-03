// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';

class SearchModel {
  final String filename;
  final double score;
  final String imageBase64;

  SearchModel({
    required this.filename,
    required this.score,
    required this.imageBase64,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) {
    return SearchModel(
        filename: json['filename'],
        score: (json['score'] as num).toDouble(),
        imageBase64: json['image_base64']);
  }
}

class PostImageForSearchModel {
  final dynamic file;
  PostImageForSearchModel({
    required this.file,
  });
  Map<String, dynamic> toMultipartData() {
    return {
      'file': file,
    };
  }
}
