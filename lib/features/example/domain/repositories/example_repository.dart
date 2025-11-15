import '../entities/example_entity.dart';
import '../../../../core/utils/result.dart';

/// Repository interface - defined in domain layer
abstract class ExampleRepository {
  /// Get all examples
  Future<Result<List<ExampleEntity>>> getExamples();

  /// Get example by id
  Future<Result<ExampleEntity>> getExampleById(String id);

  /// Create example
  Future<Result<ExampleEntity>> createExample({
    required String name,
    String? description,
  });

  /// Update example
  Future<Result<ExampleEntity>> updateExample({
    required String id,
    String? name,
    String? description,
  });

  /// Delete example
  Future<Result<void>> deleteExample(String id);
}

