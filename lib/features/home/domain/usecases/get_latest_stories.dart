// lib/features/home/domain/usecases/get_latest_stories.dart
import 'package:dartz/dartz.dart'; // For Either
import '../../../../core/errors/failures.dart'; // For Failure types
import '../entities/story.dart'; // For the Story entity
import '../repositories/story_repository.dart'; // For the HomeStoryRepository interface

class GetLatestStories {
  final StoryRepository repository;

  GetLatestStories(this.repository);

  // The 'call' method makes this class callable like a function
  Future<Either<Failure, List<Story>>> call() async {
    return await repository.getLatestStories();
  }
}

