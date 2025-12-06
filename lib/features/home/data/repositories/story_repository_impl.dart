// lib/features/home/data/repositories/story_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/story.dart';
import '../../domain/repositories/story_repository.dart';
import '../datasources/story_remote_datasource.dart';
import '../models/story_model.dart';

class StoryRepositoryImpl implements StoryRepository {
  final StoryRemoteDataSource remoteDataSource;

  StoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Story>>> getLatestStories() async {
    try {
      final List<StoryModel> remoteStories = await remoteDataSource.getLatestStories();
      final List<Story> stories = remoteStories.map((model) => Story(
        id: model.id,
        title: model.title,
        description: model.description,
        type: model.type,
        author: model.author,
        content: model.content,
        featured: model.featured,
        views: model.views,
        editorsPick: model.editorsPick,
        topStory: model.topStory,
        category: model.category,
        bannerImage: model.bannerImage,
        createdAt: model.createdAt,
      )).toList();
      return Right(stories);
    } on Failure catch (e) {
      return Left(e);
    }
  }
}
