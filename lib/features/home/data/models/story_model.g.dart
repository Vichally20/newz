// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoryModel _$StoryModelFromJson(Map<String, dynamic> json) => StoryModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      type: json['type'] as String?,
      author: json['author'] as String?,
      content: json['content'] as String?,
      featured: json['featured'] as String?,
      views: (json['views'] as num?)?.toInt(),
      editorsPick: json['editors_pick'] as String?,
      topStory: json['top_story'] as String?,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      bannerImage: json['banner_image'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$StoryModelToJson(StoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'description': instance.description,
      'status': instance.status,
      'type': instance.type,
      'author': instance.author,
      'content': instance.content,
      'featured': instance.featured,
      'views': instance.views,
      'editors_pick': instance.editorsPick,
      'top_story': instance.topStory,
      'category': instance.category,
      'banner_image': instance.bannerImage,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      categoryId: (json['category_id'] as num).toInt(),
      categoryName: json['category_name'] as String?,
      totalStories: (json['total_stories'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CategoryModelToJson(CategoryModel instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'total_stories': instance.totalStories,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
