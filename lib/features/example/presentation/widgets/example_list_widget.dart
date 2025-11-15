import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/example_entity.dart';
import '../bloc/example_bloc.dart';
import '../bloc/example_event.dart';

/// Widget untuk menampilkan list examples
class ExampleListWidget extends StatelessWidget {
  final List<ExampleEntity> examples;

  const ExampleListWidget({
    super.key,
    required this.examples,
  });

  @override
  Widget build(BuildContext context) {
    if (examples.isEmpty) {
      return const Center(
        child: Text('No examples found'),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<ExampleBloc>().add(const RefreshExamplesEvent());
      },
      child: ListView.builder(
        itemCount: examples.length,
        itemBuilder: (context, index) {
          final example = examples[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(example.name),
              subtitle: example.description != null
                  ? Text(example.description!)
                  : null,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      // Show edit dialog
                      _showEditDialog(context, example);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      _showDeleteDialog(context, example.id);
                    },
                  ),
                ],
              ),
              onTap: () {
                // Navigate to detail page
                context.read<ExampleBloc>().add(
                      LoadExampleByIdEvent(example.id),
                    );
              },
            ),
          );
        },
      ),
    );
  }

  void _showEditDialog(BuildContext context, ExampleEntity example) {
    final nameController = TextEditingController(text: example.name);
    final descriptionController = TextEditingController(
      text: example.description ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Example'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ExampleBloc>().add(
                    UpdateExampleEvent(
                      id: example.id,
                      name: nameController.text,
                      description: descriptionController.text.isEmpty
                          ? null
                          : descriptionController.text,
                    ),
                  );
              Navigator.pop(dialogContext);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Example'),
        content: const Text('Are you sure you want to delete this example?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ExampleBloc>().add(DeleteExampleEvent(id));
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

