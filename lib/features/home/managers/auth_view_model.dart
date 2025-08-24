import 'package:flutter/material.dart';

import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository authRepository;

  AuthViewModel({required this.authRepository});

  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> fetchUser(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await authRepository.getUserDetails(id);
    } catch (e) {
      debugPrint("Auth error: $e");
    }
    _isLoading = false;
    notifyListeners();
  }
}
