// lib/features/home/data/models/story_model.dart
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'story_model.g.dart';

@JsonSerializable()
class StoryModel extends Equatable {
  const StoryModel({
    required this.id,
    this.title,
    this.subtitle,
    this.description,
    this.status,
    this.type,
    this.author,
    this.content,
    this.featured,
    this.views,
    this.editorsPick,
    this.topStory,
    this.category,
    this.bannerImage,
    this.createdAt,
    this.updatedAt,
  });

  final int id;
  final String? title;
  final String? subtitle;
  final String? description;
  final String? status;
  final String? type;
  final String? author;
  final String? content;
  final String? featured;
  final int? views;
  @JsonKey(name: 'editors_pick')
  final String? editorsPick;
  @JsonKey(name: 'top_story')
  final String? topStory;
  final CategoryModel? category;
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  factory StoryModel.fromJson(Map<String, dynamic> json) =>
      _$StoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$StoryModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    description,
    status,
    type,
    author,
    content,
    featured,
    views,
    editorsPick,
    topStory,
    category,
    bannerImage,
    createdAt,
    updatedAt,
  ];
}

@JsonSerializable()
class CategoryModel extends Equatable {
  const CategoryModel({
    required this.categoryId,
    this.categoryName,
    this.totalStories,
    this.createdAt,
    this.updatedAt,
  });

  @JsonKey(name: 'category_id')
  final int categoryId;
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @JsonKey(name: 'total_stories')
  final int? totalStories;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);

  @override
  List<Object?> get props => [
    categoryId,
    categoryName,
    totalStories,
    createdAt,
    updatedAt,
  ];
}
