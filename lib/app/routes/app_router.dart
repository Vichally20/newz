// lib/app/routing/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:newz/features/home/domain/entities/story.dart';
import '../../features/home/presentation/view/home_page.dart';
import '../../features/home/presentation/view/storydetail_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/', // Sets the initial route
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(), // Home Page
      ),
      GoRoute(
        path: '/story/:storyId', // Dynamic route for story details
        builder: (context, state) {
          final story = state.extra as Story; // Extract storyId from path
          return StoryDetailsPage(story: story);
        },
      ),
      // GoRoute(
      //   path: '/bookmarks', // Route for the bookmarks page
      //   builder: (context, state) => const BookmarksPage(),
      // ),
      // Add routes for categories, search results etc. here as you build them
    ],
  );
}
