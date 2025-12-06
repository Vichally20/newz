import 'package:flutter/material.dart';
import 'package:newz/core/utils/date_formatter.dart';
import 'package:go_router/go_router.dart';
import 'package:newz/features/home/domain/entities/story.dart';

class StoryDetailsPage extends StatelessWidget {
  final Story story;

  const StoryDetailsPage({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          //using go router context.pop to go to previous page
          onPressed: () => context.pop(),
        ),
        title: Text(story.category?.categoryName ?? 'Story'),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Image
            if (story.bannerImage != null)
              Image.network(
                story.bannerImage!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.grey,
                      size: 50,
                    ),
                  );
                },
              ),

            // Content Padding
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    story.title ?? 'No Title Available',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Author and Date Info
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        story.author ?? 'Unknown Author',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 16),
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      if (story.createdAt != null)
                        Text(
                          DateFormatter.formatPublishedDate(story.createdAt!),
                          style: textTheme.bodyMedium,
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.remove_red_eye_outlined,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${story.views ?? 0} views',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),

                  const Divider(height: 32),

                  // Story Content
                  Text(
                    story.content ?? 'No content available for this story.',
                    style: textTheme.bodyLarge?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
