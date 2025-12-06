import 'package:hive_flutter/hive_flutter.dart';
import '../../core/errors/failures.dart';
import 'package:dartz/dartz.dart';

class LocalStorageService {
  final String boxName;
  Box? _box;

  LocalStorageService(this.boxName);

  Future<void> init() async {
    if (!Hive.isBoxOpen(boxName)) {
      _box = await Hive.openBox(boxName);
    } else {
      _box = Hive.box(boxName);
    }
  }

  Future<Either<Failure, void>> put<T>(String key, T value) async {
    try {
      await _box?.put(key, value);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to put data: $e'));
    }
  }

  Either<Failure, T?> get<T>(String key) {
    try {
      return Right(_box?.get(key) as T?);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get data: $e'));
    }
  }

  Future<Either<Failure, void>> delete(String key) async {
    try {
      await _box?.delete(key);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to delete data: $e'));
    }
  }

  Either<Failure, bool> containsKey(String key) {
    try {
      return Right(_box?.containsKey(key) ?? false);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to check key: $e'));
    }
  }

  Future<Either<Failure, void>> clear() async {
    try {
      await _box?.clear();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to clear box: $e'));
    }
  }
}