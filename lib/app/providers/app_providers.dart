import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../core/local_storage/local_storage_service.dart';
import '../../features/home/data/datasources/story_remote_datasource.dart';
import '../../features/home/data/repositories/story_repository_impl.dart';
import '../../features/home/domain/usecases/get_latest_stories.dart';
import '../../features/home/presentation/viewmodel/home_viewmodel.dart';

class AppProviders {
  static Future<List<SingleChildWidget>> get providers async {
    // We will put the generic LocalStorageService here,
    // although for bookmarks we use a feature-specific data source.
    // This generic one could be for app settings, etc.
    final genericLocalStorageService = LocalStorageService('app_settings');
    await genericLocalStorageService.init(); // Initialize the generic box

    /// Initialize Hive Box for Bookmarks (feature-specific)
    // final bookmarkBox = await Hive.openBox(HiveConstants.bookmarksBox);
    // final bookmarkLocalDataSource = BookmarkLocalDataSourceImpl(bookmarkBox);

    return [
      // Core Providers
      Provider<http.Client>(create: (_) => http.Client()),
      // Provider for a generic local storage service (e.g., for app settings)
      // This is the generic one, distinct from the feature-specific bookmark one.
      Provider<LocalStorageService>(create: (_) => genericLocalStorageService),

      // Data Sources
      Provider<StoryRemoteDataSource>(
        create: (context) =>
            StoryRemoteDataSourceImpl(client: context.read<http.Client>()),
      ),
      // Provider<StoryDetailRemoteDataSource>(
      //   create: (context) => StoryDetailRemoteDataSourceImpl(
      //     client: context.read<http.Client>(),
      //   ),
      // ),
      // // Provide the initialized feature-specific bookmark local data source
      // Provider<BookmarkLocalDataSource>(
      //   create: (_) => bookmarkLocalDataSource,
      // ),

      // Repositories
      Provider<StoryRepositoryImpl>(
        create: (context) => StoryRepositoryImpl(
          remoteDataSource: context.read<StoryRemoteDataSource>(),
        ),
      ),
      // Provider<StoryDetailRepositoryImpl>(
      //   create: (context) => StoryDetailRepositoryImpl(
      //     remoteDataSource: context.read<StoryDetailRemoteDataSource>(),
      //   ),
      // ),
      // Provider<BookmarkRepositoryImpl>(
      //   create: (context) => BookmarkRepositoryImpl(
      //     localDataSource: context.read<BookmarkLocalDataSource>(),
      //   ),
      // ),

      // Use Cases
      Provider<GetLatestStories>(
        create: (context) =>
            GetLatestStories(context.read<StoryRepositoryImpl>()),
      ),
      // Provider<GetSingleStory>(
      //   create: (context) => GetSingleStory(
      //     context.read<StoryDetailRepositoryImpl>(),
      //   ),
      // ),
      // Provider<AddBookmark>(
      //   create: (context) => AddBookmark(
      //     context.read<BookmarkRepositoryImpl>(),
      //   ),
      // ),
      // Provider<RemoveBookmark>(
      //   create: (context) => RemoveBookmark(
      //     context.read<BookmarkRepositoryImpl>(),
      //   ),
      // ),
      // Provider<GetBookmarks>(
      //   create: (context) => GetBookmarks(
      //     context.read<BookmarkRepositoryImpl>(),
      //   ),
      // ),
      // Provider<IsStoryBookmarked>(
      //   create: (context) => IsStoryBookmarked(
      //     context.read<BookmarkRepositoryImpl>(),
      //   ),
      // ),

      // ViewModels (Use ChangeNotifierProvider for these as they change state)
      ChangeNotifierProvider<HomeViewModel>(
        create: (context) => HomeViewModel(context.read<GetLatestStories>()),
      ),
      // ChangeNotifierProvider<StoryDetailsViewModel>(
      //   create: (context) => StoryDetailsViewModel(
      //     context.read<GetSingleStory>(),
      //     context.read<IsStoryBookmarked>(),
      //     context.read<AddBookmark>(),
      //     context.read<RemoveBookmark>(),
      //   ),
      // ),
      // ChangeNotifierProvider<BookmarkViewModel>(
      //   create: (context) => BookmarkViewModel(
      //     context.read<GetBookmarks>(),
      //   ),
      // ),
    ];
  }
}
