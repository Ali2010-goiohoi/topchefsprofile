import 'package:flutter/material.dart';

import '../../../data/models/category_model.dart';
import '../../../data/repositories/category_repository.dart';

class CategoryViewModel extends ChangeNotifier {
  final CategoryRepository categoryRepository;

  CategoryViewModel({required this.categoryRepository});

  List<Category> _categories = [];
  bool _isLoading = false;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;

  Future<void> fetchCategories() async {
    _isLoading = true;
    notifyListeners();
    try {
      _categories = await categoryRepository.getCategories();
    } catch (e) {
      debugPrint("Category error: $e");
    }
    _isLoading = false;
    notifyListeners();
  }
}
