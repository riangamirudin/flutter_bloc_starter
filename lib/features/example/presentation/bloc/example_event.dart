import 'package:equatable/equatable.dart';

/// Base class for example events
abstract class ExampleEvent extends Equatable {
  const ExampleEvent();

  @override
  List<Object?> get props => [];
}

/// Event untuk load examples
class LoadExamplesEvent extends ExampleEvent {
  const LoadExamplesEvent();
}

/// Event untuk load example by id
class LoadExampleByIdEvent extends ExampleEvent {
  final String id;

  const LoadExampleByIdEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// Event untuk create example
class CreateExampleEvent extends ExampleEvent {
  final String name;
  final String? description;

  const CreateExampleEvent({
    required this.name,
    this.description,
  });

  @override
  List<Object?> get props => [name, description];
}

/// Event untuk update example
class UpdateExampleEvent extends ExampleEvent {
  final String id;
  final String? name;
  final String? description;

  const UpdateExampleEvent({
    required this.id,
    this.name,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, description];
}

/// Event untuk delete example
class DeleteExampleEvent extends ExampleEvent {
  final String id;

  const DeleteExampleEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// Event untuk refresh examples
class RefreshExamplesEvent extends ExampleEvent {
  const RefreshExamplesEvent();
}
