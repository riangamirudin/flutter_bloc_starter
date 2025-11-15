import 'package:flutter/material.dart';

/// Widget untuk menampilkan loading state
class ExampleLoadingWidget extends StatelessWidget {
  const ExampleLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}

