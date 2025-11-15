import 'package:injectable/injectable.dart';
import '../entities/example_entity.dart';
import '../repositories/example_repository.dart';
import '../../../../core/utils/result.dart';

/// Use case untuk update example
@injectable
class UpdateExampleUseCase {
  final ExampleRepository repository;

  UpdateExampleUseCase(this.repository);

  Future<Result<ExampleEntity>> call({
    required String id,
    String? name,
    String? description,
  }) async {
    return await repository.updateExample(
      id: id,
      name: name,
      description: description,
    );
  }
}

