import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow_pro/app/data/repositories/task_repository.dart';
import 'package:taskflow_pro/app/data/repositories/user_repository.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';
import 'package:taskflow_pro/app/providers/theme_provider.dart';
import 'package:taskflow_pro/app/providers/user_provider.dart';

final sl = GetIt.instance;

Future<void> setupLocator() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  // Repositories
  sl.registerLazySingleton(() => UserRepository(sl()));
  sl.registerLazySingleton(() => TaskRepository(sl()));

  // Providers
  sl.registerLazySingleton(() => ThemeProvider(sl()));
  sl.registerLazySingleton(() => UserProvider(sl()));
  sl.registerLazySingleton(() => TaskProvider(sl()));
}
