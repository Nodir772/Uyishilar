import 'package:json_annotation/json_annotation.dart';

part 'categories_model.g.dart';

@JsonSerializable()
class CategoryModel {
  final int id;
  final String title;
  final String icon;
  final int totalCourses;

  CategoryModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.totalCourses,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}
