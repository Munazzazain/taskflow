class AppConstants {
  // SharedPreferences Keys
  static const String themeKey = 'theme';
  static const String userKey = 'user';
  static const String tasksKey = 'tasks';
  static const String loggedInKey = 'loggedIn';

  // Motivational Quotes
  static const List<String> motivationalQuotes = [
    "Small progress is still progress.",
    "Focus on one task at a time.",
    "Success comes from consistency.",
    "The secret of getting ahead is getting started.",
    "Don't watch the clock; do what it does. Keep going.",
    "The only way to do great work is to love what you do.",
    "Believe you can and you're halfway there.",
  ];
}

enum TaskCategory {
  personal,
  work,
  study,
  shopping,
  health,
}

enum TaskPriority {
  high,
  medium,
  low,
}

extension TaskCategoryExtension on TaskCategory {
  String get name {
    return toString().split('.').last[0].toUpperCase() +
        toString().split('.').last.substring(1);
  }
}

extension TaskPriorityExtension on TaskPriority {
  String get name {
    return toString().split('.').last[0].toUpperCase() +
        toString().split('.').last.substring(1);
  }
}
