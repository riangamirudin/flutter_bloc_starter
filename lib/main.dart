import 'package:flutter/material.dart';
import 'core/di/injection_container.dart';
import 'features/example/presentation/pages/example_page.dart';
import 'features/example/presentation/bloc/example_bloc_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await configureDependencies();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter BLoC Starter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ExampleBlocProvider(
        child: ExamplePage(),
      ),
    );
  }
}
