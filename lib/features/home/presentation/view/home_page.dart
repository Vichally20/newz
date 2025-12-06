// lib/features/home/presentation/view/home_page.dart
import 'package:flutter/material.dart';
import 'package:newz/core/constants/app_config_constant.dart';
import 'package:provider/provider.dart';
import '../../../../core/common_widgets/skeleton_loader.dart';
import '../viewmodel/home_viewmodel.dart';
import '../widget/story_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load initial data when the page is created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadInitialData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeState = context.watch<HomeViewModel>().state;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'NewZ',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                  border: Theme.of(context).inputDecorationTheme.border,
                  focusedBorder: Theme.of(
                    context,
                  ).inputDecorationTheme.focusedBorder,
                  enabledBorder: Theme.of(
                    context,
                  ).inputDecorationTheme.enabledBorder,
                  focusedErrorBorder: Theme.of(
                    context,
                  ).inputDecorationTheme.focusedErrorBorder,
                  errorBorder: Theme.of(
                    context,
                  ).inputDecorationTheme.errorBorder,
                  hintText: 'Search stories by title...',
                  prefixIcon: Icon(
                    Icons.search,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
                onChanged: (query) {
                  // TODO: Implement search functionality
                },
              ),
              const SizedBox(height: 24),
              Text('Categories', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              // Categories list would go here
              const SizedBox(height: 100, child: Center(child: Placeholder())),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Latest Stories',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  InkWell(
                    child: Text(
                      'Click for more >>>',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.teal[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {}, // go to full latest news page
                  ),
                ],
              ),
              const SizedBox(height: 12),
              homeState.isLoading
                  ? Column(
                      children: List.generate(
                        AppConfigConstants.defaultLatestStoriesPerPage,
                        // Number of shimmer items
                        (index) => Padding(
                          padding: EdgeInsets.only(bottom: 12.0),
                          child: SkeletonLoader(
                            height: 100,
                            width: double.infinity,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            baseColor:
                                Colors.grey[500]!, // Replace with a valid color
                            highlightColor:
                                Colors.white, // Replace with a valid color
                          ),
                        ),
                      ),
                    )
                  : homeState.error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Error: ${homeState.error?.message ?? 'An unknown error occurred.'}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: homeState.latestStories.length,
                      itemBuilder: (context, index) {
                        final story = homeState.latestStories[index];
                        return StoryCard(story: story);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
