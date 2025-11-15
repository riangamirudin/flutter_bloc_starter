import 'package:injectable/injectable.dart';
import '../entities/example_entity.dart';
import '../repositories/example_repository.dart';
import '../../../../core/utils/result.dart';

/// Use case untuk mendapatkan example by id
@injectable
class GetExampleByIdUseCase {
  final ExampleRepository repository;

  GetExampleByIdUseCase(this.repository);

  Future<Result<ExampleEntity>> call(String id) async {
    return await repository.getExampleById(id);
  }
}

