// lib/features/home/presentation/viewmodel/home_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/story.dart';
import '../../domain/usecases/get_latest_stories.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final List<Story> latestStories;
  final Failure? error;

  const HomeState({
    this.isLoading = false,
    this.latestStories = const [],
    this.error,
  });

  HomeState copyWith({
    bool? isLoading,
    List<Story>? latestStories,
    Failure? error,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      latestStories: latestStories ?? this.latestStories,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, latestStories, error];
}

class HomeViewModel extends ChangeNotifier {
  final GetLatestStories getLatestStories;
  
  HomeViewModel(this.getLatestStories);

  HomeState _state = const HomeState();
  HomeState get state => _state;

  Future<void> loadInitialData() async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    await Future.delayed(const Duration(seconds: 5));
    final result = await getLatestStories.call();

    result.fold(
      (failure) {
        _state = _state.copyWith(
          isLoading: false,
          error: failure,
          latestStories: [],
        );
      },
      (stories) {
        _state = _state.copyWith(
          isLoading: false,
          latestStories: stories,
          error: null,
        );
      },
    );
    notifyListeners();
  }
}
