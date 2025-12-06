// lib/core/errors/failures.dart
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  // FIX: Add a required 'message' property to the base Failure class
  const Failure({required this.message, this.properties = const []});

  final String message;
  final List<dynamic> properties;

  @override
  List<Object?> get props => [message, properties];
}

class ServerFailure extends Failure {
  // FIX: Pass the message to the superclass constructor
  const ServerFailure({super.message = 'An unexpected server error occurred.'});

  @override
  List<Object?> get props => [message];
}

class CacheFailure extends Failure {
  // FIX: Pass the message to the superclass constructor
  const CacheFailure({super.message = 'A cache error occurred.'});

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  // FIX: Pass the message to the superclass constructor
  const NetworkFailure({super.message = 'No Internet connection.'});

  @override
  List<Object?> get props => [message];
}
