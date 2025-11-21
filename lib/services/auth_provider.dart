import 'package:flutter/material.dart';
import '../models/users_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  UserProfile? _user;
  bool _isLoading = false;

  UserProfile? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;


  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();
    
  
    final authenticatedUser = await authenticateUser(username, password);

    _isLoading = false;

    if (authenticatedUser != null) {
      _user = authenticatedUser;
      notifyListeners();
      return true;
    } else {
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }

  void setUser(UserProfile authenticatedUser) {}
}