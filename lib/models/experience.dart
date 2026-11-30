import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    this.title = '',
    this.description = '',
    this.category = '',
    this.thumbnail = '',
    this.startedAt,
    this.endedAt,
  });

  final String? id;

  @JsonKey(defaultValue: '')
  final String title;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(defaultValue: '')
  final String category;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  final String? startedAt;
  final String? endedAt;

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  // TODO: Implement factory Project.fromJson(Map<String, dynamic> json)
  // delegating to _$ProjectFromJson(json)

  // TODO: Declare final String fields for description, techStack, projectUrl,
  // and projectImageUrl (annotated with @JsonKey(defaultValue: ''))
  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
  // TODO: Implement Map<String, dynamic> toJson() delegating to _$ProjectToJson(this)
}
