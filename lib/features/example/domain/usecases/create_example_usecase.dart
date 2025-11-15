import 'package:injectable/injectable.dart';
import '../entities/example_entity.dart';
import '../repositories/example_repository.dart';
import '../../../../core/utils/result.dart';

/// Use case untuk membuat example baru
@injectable
class CreateExampleUseCase {
  final ExampleRepository repository;

  CreateExampleUseCase(this.repository);

  Future<Result<ExampleEntity>> call({
    required String name,
    String? description,
  }) async {
    return await repository.createExample(
      name: name,
      description: description,
    );
  }
}

