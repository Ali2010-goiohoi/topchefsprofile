import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api_client.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/category_repository.dart';
import 'data/repositories/recipe_repository.dart';
import 'features/home/managers/auth_view_model.dart';
import 'features/home/managers/category_view_model.dart';
import 'features/home/managers/recipe_view_model.dart';
import 'features/home/pages/home_page.dart';


void main() {
  final apiClient = ApiClient();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepository: AuthRepository(apiClient)),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoryViewModel(categoryRepository: CategoryRepository(apiClient)),
        ),
        ChangeNotifierProvider(
          create: (_) => RecipeViewModel(recipeRepository: RecipeRepository(apiClient)),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
