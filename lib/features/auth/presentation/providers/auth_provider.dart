
import 'package:flutter/foundation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/errors/failures.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository authRepository;

  AuthProvider({required this.authRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Failure? _error;
  Failure? get error => _error;

  UserEntity? _user;
  UserEntity? get user => _user;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> login(String userName, String password, String comId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await authRepository.login(userName, password, comId);
      _isLoggedIn = true;
      _error = null;
    } on Failure catch (failure) {
      _error = failure;
      _isLoggedIn = false;
      _user = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> checkLoginStatus() async {
    try {
      _isLoggedIn = await authRepository.isUserLoggedIn();
    } on Failure catch (failure) {
      _error = failure;
      _isLoggedIn = false;
    }
    notifyListeners();
  }

  Future<void> logout() async {
    try {
      await authRepository.logout();
      _isLoggedIn = false;
      _user = null;
      _error = null;
    } on Failure catch (failure) {
      _error = failure;
    }
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}