// lib/features/home/domain/repositories/story_repository.dart
import 'package:dartz/dartz.dart'; // For Either
import '../../../../core/errors/failures.dart'; // For Failure types
import '../entities/story.dart'; // For the Story entity

abstract class StoryRepository {
  Future<Either<Failure, List<Story>>> getLatestStories();
}
