import 'package:flutter/material.dart';
import 'package:taskflow_pro/app/data/repositories/user_repository.dart';
import 'package:taskflow_pro/models/user_model.dart';
import 'package:uuid/uuid.dart';

class UserProvider with ChangeNotifier {
  final UserRepository _userRepository;
  UserModel? _currentUser;

  UserProvider(this._userRepository) {
    _loadCurrentUser();
  }

  UserModel? get currentUser => _currentUser;

  bool get isLoggedIn => _userRepository.isLoggedIn();

  void _loadCurrentUser() {
    _currentUser = _userRepository.getCurrentUser();
    notifyListeners();
  }

  Future<bool> signUp(String name, String email, String password) async {
    final user = UserModel(
      id: const Uuid().v4(),
      name: name,
      email: email,
      password: password,
      joinedDate: DateTime.now(),
    );
    await _userRepository.saveUser(user);
    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password) async {
    final user = await _userRepository.getUser(email, password);
    if (user != null) {
      _currentUser = user;
      await _userRepository.saveCurrentUser(user);
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _userRepository.logout();
    _currentUser = null;
    notifyListeners();
  }
}
