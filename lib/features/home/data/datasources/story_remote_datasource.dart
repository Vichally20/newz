// lib/features/home/data/datasources/story_remote_data_source.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constant.dart';
import '../../../../core/constants/app_config_constant.dart';
import '../../../../core/errors/failures.dart';
import '../models/story_model.dart';

abstract class StoryRemoteDataSource {
  Future<List<StoryModel>> getLatestStories();
}

class StoryRemoteDataSourceImpl implements StoryRemoteDataSource {
  final http.Client client;

  StoryRemoteDataSourceImpl({required this.client});

  @override
  Future<List<StoryModel>> getLatestStories() async {
    final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.latestStoriesEndpoint}?page=1&per_page=${AppConfigConstants.defaultLatestStoriesPerPage}'
    );
    final response = await client.get(uri,
      headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);

      // Correctly handle the nested JSON structure
      if (decodedResponse is Map<String, dynamic> &&
          decodedResponse.containsKey('data') &&
          decodedResponse['data'] is Map<String, dynamic> &&
          decodedResponse['data'].containsKey('data') &&
          decodedResponse['data']['data'] is List) {

        final List<dynamic> storiesJson = decodedResponse['data']['data'];

        if (storiesJson.isEmpty) {
          throw const ServerFailure(message: 'No latest stories found.');
        }

        return storiesJson.map((json) => StoryModel.fromJson(json)).toList();
      } else {
        throw const ServerFailure(message: 'Invalid API response format for latest stories.');
      }
    } else {
      throw const ServerFailure(message: 'Failed to fetch latest stories from API.');
    }
  }
}
