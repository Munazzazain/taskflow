import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow_pro/app/config/constants.dart';
import 'package:taskflow_pro/models/user_model.dart';

class UserRepository {
  final SharedPreferences _prefs;

  UserRepository(this._prefs);

  Future<void> saveUser(UserModel user) async {
    final users = await _getUsers();
    users.add(user);
    await _prefs.setString(AppConstants.userKey, json.encode(users.map((u) => u.toMap()).toList()));
  }

  Future<UserModel?>getUser(String email, String password) async {
    final users = await _getUsers();
    try {
      return users.firstWhere((user) => user.email == email && user.password == password);
    } catch (e) {
      return null;
    }
  }

  Future<List<UserModel>> _getUsers() async {
    final usersString = _prefs.getString(AppConstants.userKey);
    if (usersString != null) {
      final List<dynamic> userList = json.decode(usersString);
      return userList.map((userMap) => UserModel.fromMap(userMap)).toList();
    }
    return [];
  }

  Future<void> saveCurrentUser(UserModel user) async {
    await _prefs.setString('currentUser', user.toJson());
    await _prefs.setBool(AppConstants.loggedInKey, true);
  }

  UserModel? getCurrentUser() {
    final userString = _prefs.getString('currentUser');
    if (userString != null) {
      return UserModel.fromJson(userString);
    }
    return null;
  }

  Future<void> logout() async {
    await _prefs.remove('currentUser');
    await _prefs.setBool(AppConstants.loggedInKey, false);
  }

  bool isLoggedIn() {
    return _prefs.getBool(AppConstants.loggedInKey) ?? false;
  }
}
