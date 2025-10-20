import 'package:json_annotation/json_annotation.dart';

part 'social_accounts_model.g.dart';

@JsonSerializable()
class SocialAccountModel {
  final int id;
  final String title;
  final String link;
  final String icon;

  SocialAccountModel({
    required this.id,
    required this.title,
    required this.link,
    required this.icon,
  });

  factory SocialAccountModel.fromJson(Map<String, dynamic> json) =>
      _$SocialAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocialAccountModelToJson(this);
}
