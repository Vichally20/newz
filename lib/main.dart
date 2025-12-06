import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app_widget.dart';
import 'app/providers/app_providers.dart';
// These imports are crucial for Hive.registerAdapter
import 'features/home/domain/entities/story.dart'; // Make sure Story is annotated for Hive

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive and register adapters
  await Hive.initFlutter();
  // IMPORTANT: Hive.registerAdapter() must be called after Hive.initFlutter()
  // and BEFORE opening any boxes that will store this type.
  // We will generate StoryAdapter() in the next phase.
  Hive.registerAdapter(StoryAdapter());

  // Get all global providers
  final globalProviders = await AppProviders.providers;

  runApp(MultiProvider(providers: globalProviders, child: const AppWidget()));
}
