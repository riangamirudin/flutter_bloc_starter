import 'package:equatable/equatable.dart';

/// Example entity - pure business object
class ExampleEntity extends Equatable {
  final String id;
  final String name;
  final String? description;
  final DateTime createdAt;

  const ExampleEntity({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, description, createdAt];
}

