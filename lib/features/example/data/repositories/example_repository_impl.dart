import 'package:injectable/injectable.dart';
import '../../domain/entities/example_entity.dart';
import '../../domain/repositories/example_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../datasources/example_remote_data_source.dart';
import '../datasources/example_local_data_source.dart';

/// Repository implementation
@LazySingleton(as: ExampleRepository)
class ExampleRepositoryImpl implements ExampleRepository {
  final ExampleRemoteDataSource remoteDataSource;
  final ExampleLocalDataSource localDataSource;

  ExampleRepositoryImpl(
    this.remoteDataSource,
    this.localDataSource,
  );

  @override
  Future<Result<List<ExampleEntity>>> getExamples() async {
    try {
      // Try to get from remote first
      final remoteExamples = await remoteDataSource.getExamples();
      
      // Cache the results
      await localDataSource.cacheExamples(remoteExamples);
      
      return Success(remoteExamples);
    } on ServerException catch (e) {
      // If remote fails, try to get from cache
      try {
        final cachedExamples = await localDataSource.getCachedExamples();
        return Success(cachedExamples);
      } catch (_) {
        return Error(ServerFailure(e.message).message);
      }
    } on NetworkException catch (e) {
      // If network fails, try cache
      try {
        final cachedExamples = await localDataSource.getCachedExamples();
        return Success(cachedExamples);
      } catch (_) {
        return Error(NetworkFailure(e.message).message);
      }
    } catch (e) {
      return Error(UnknownFailure(e.toString()).message);
    }
  }

  @override
  Future<Result<ExampleEntity>> getExampleById(String id) async {
    try {
      final example = await remoteDataSource.getExampleById(id);
      return Success(example);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message).message);
    } on NetworkException catch (e) {
      return Error(NetworkFailure(e.message).message);
    } catch (e) {
      return Error(UnknownFailure(e.toString()).message);
    }
  }

  @override
  Future<Result<ExampleEntity>> createExample({
    required String name,
    String? description,
  }) async {
    try {
      final example = await remoteDataSource.createExample(
        name: name,
        description: description,
      );
      return Success(example);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message).message);
    } on NetworkException catch (e) {
      return Error(NetworkFailure(e.message).message);
    } catch (e) {
      return Error(UnknownFailure(e.toString()).message);
    }
  }

  @override
  Future<Result<ExampleEntity>> updateExample({
    required String id,
    String? name,
    String? description,
  }) async {
    try {
      final example = await remoteDataSource.updateExample(
        id: id,
        name: name,
        description: description,
      );
      return Success(example);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message).message);
    } on NetworkException catch (e) {
      return Error(NetworkFailure(e.message).message);
    } catch (e) {
      return Error(UnknownFailure(e.toString()).message);
    }
  }

  @override
  Future<Result<void>> deleteExample(String id) async {
    try {
      await remoteDataSource.deleteExample(id);
      return const Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message).message);
    } on NetworkException catch (e) {
      return Error(NetworkFailure(e.message).message);
    } catch (e) {
      return Error(UnknownFailure(e.toString()).message);
    }
  }
}

