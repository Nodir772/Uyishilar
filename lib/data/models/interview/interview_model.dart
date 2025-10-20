import 'package:json_annotation/json_annotation.dart';

part 'interview_model.g.dart';

@JsonSerializable()
class InterviewModel {
  final int id;
  final String user;
  final String title;
  final String image;
  final num duration;

  InterviewModel({
    required this.id,
    required this.user,
    required this.title,
    required this.image,
    required this.duration,
  });

  factory InterviewModel.fromJson(Map<String, dynamic> json) =>
      _$InterviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$InterviewModelToJson(this);
}

