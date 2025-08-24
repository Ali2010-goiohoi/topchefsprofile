import 'package:flutter/material.dart';

import '../../../data/models/recipe_model.dart';
import '../../../data/repositories/recipe_repository.dart';

class RecipeViewModel extends ChangeNotifier {
  final RecipeRepository recipeRepository;

  RecipeViewModel({required this.recipeRepository});

  List<Recipe> _recipes = [];
  Recipe? _recipeDetail;
  bool _isLoading = false;

  List<Recipe> get recipes => _recipes;
  Recipe? get recipeDetail => _recipeDetail;
  bool get isLoading => _isLoading;

  Future<void> fetchRecipes({int? categoryId}) async {
    _isLoading = true;
    notifyListeners();
    try {
      _recipes = await recipeRepository.getRecipes(categoryId: categoryId);
    } catch (e) {
      debugPrint("Recipe error: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchRecipeDetail(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      _recipeDetail = await recipeRepository.getRecipeDetail(id);
    } catch (e) {
      debugPrint("Recipe detail error: $e");
    }
    _isLoading = false;
    notifyListeners();
  }
}
