// lib/features/home/domain/entities/story.dart
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import '../../data/models/story_model.dart';

part 'story.g.dart';

// The domain entity, also annotated for Hive for local storage
@HiveType(typeId: 0)
class Story extends Equatable {
  const Story({
    required this.id,
    this.title,
    this.description,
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
  });

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String? title;
  @HiveField(2)
  final String? description;
  @HiveField(3)
  final String? type;
  @HiveField(4)
  final String? author;
  @HiveField(5)
  final String? content;
  @HiveField(6)
  final String? featured;
  @HiveField(7)
  final int? views;
  @HiveField(8)
  final String? editorsPick;
  @HiveField(9)
  final String? topStory;
  @HiveField(10)
  final CategoryModel? category;
  @HiveField(11)
  final String? bannerImage;
  @HiveField(12)
  final String? createdAt;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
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
  ];
}
