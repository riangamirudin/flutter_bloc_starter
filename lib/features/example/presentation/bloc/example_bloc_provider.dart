import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../../domain/repositories/example_repository.dart';
import '../../domain/usecases/get_examples_usecase.dart';
import '../../domain/usecases/get_example_by_id_usecase.dart';
import '../../domain/usecases/create_example_usecase.dart';
import '../../domain/usecases/update_example_usecase.dart';
import '../../domain/usecases/delete_example_usecase.dart';
import 'example_bloc.dart';
import 'example_event.dart';

/// Provider untuk ExampleBloc
class ExampleBlocProvider extends StatelessWidget {
  final Widget child;

  const ExampleBlocProvider({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Manual instantiation (akan diganti dengan DI setelah build_runner)
    // Setelah run build_runner, gunakan getIt untuk mendapatkan dependencies
    final repository = getIt<ExampleRepository>();
    
    return BlocProvider(
      create: (context) => ExampleBloc(
        getExamplesUseCase: GetExamplesUseCase(repository),
        getExampleByIdUseCase: GetExampleByIdUseCase(repository),
        createExampleUseCase: CreateExampleUseCase(repository),
        updateExampleUseCase: UpdateExampleUseCase(repository),
        deleteExampleUseCase: DeleteExampleUseCase(repository),
      )..add(const LoadExamplesEvent()),
      child: child,
    );
  }
}

