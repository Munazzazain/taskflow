import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/task_model.dart';
import '../models/user_model.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const String _userKey = 'taskflow_user';
  static const String _loginKey = 'taskflow_logged_in';
  static const String _tasksKey = 'taskflow_tasks';
  static const String _darkModeKey = 'taskflow_dark_mode';
  static const String _notificationsKey = 'taskflow_notifications';
  static const String _onboardingKey = 'taskflow_onboarding_complete';

  Future<SharedPreferences> get _prefs async => SharedPreferences.getInstance();

  Future<void> saveUser(UserModel user) async {
    final prefs = await _prefs;
    await prefs.setString(_userKey, user.toJson());
  }

  Future<UserModel?> getUser() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_userKey);
    if (raw == null) {
      return null;
    }
    return UserModel.fromJson(raw);
  }

  Future<void> saveLoginState(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_loginKey, value);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await _prefs;
    return prefs.getBool(_loginKey) ?? false;
  }

  Future<void> saveTasks(List<TaskModel> tasks) async {
    final prefs = await _prefs;
    final encoded = jsonEncode(tasks.map((task) => task.toMap()).toList());
    await prefs.setString(_tasksKey, encoded);
  }

  Future<List<TaskModel>> getTasks() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_tasksKey);
    if (raw == null || raw.isEmpty) {
      return <TaskModel>[];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => TaskModel.fromMap(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveThemeMode(bool darkMode) async {
    final prefs = await _prefs;
    await prefs.setBool(_darkModeKey, darkMode);
  }

  Future<bool> getThemeMode() async {
    final prefs = await _prefs;
    return prefs.getBool(_darkModeKey) ?? false;
  }

  Future<void> saveNotifications(bool enabled) async {
    final prefs = await _prefs;
    await prefs.setBool(_notificationsKey, enabled);
  }

  Future<bool> getNotifications() async {
    final prefs = await _prefs;
    return prefs.getBool(_notificationsKey) ?? true;
  }

  Future<void> saveOnboardingComplete(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_onboardingKey, value);
  }

  Future<bool> shouldShowOnboarding() async {
    final prefs = await _prefs;
    return prefs.getBool(_onboardingKey) ?? true;
  }

  Future<void> clearSession() async {
    final prefs = await _prefs;
    await prefs.remove(_loginKey);
  }
}
