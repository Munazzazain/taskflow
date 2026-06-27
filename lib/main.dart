import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';
import 'package:taskflow_pro/app/providers/theme_provider.dart';
import 'package:taskflow_pro/app/providers/user_provider.dart';
import 'package:taskflow_pro/app/service_locator.dart';
import 'package:taskflow_pro/screens/auth/login_screen.dart';
import 'package:taskflow_pro/screens/home/home_screen.dart';
import 'package:taskflow_pro/screens/splash_screen.dart';
import 'package:taskflow_pro/themes/dark_theme.dart';
import 'package:taskflow_pro/themes/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<ThemeProvider>()),
        ChangeNotifierProvider(create: (_) => sl<UserProvider>()),
        ChangeNotifierProvider(create: (_) => sl<TaskProvider>()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'TaskFlow Pro',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            routes: {
              '/login': (context) => const LoginScreen(),
              '/home': (context) => const HomeScreen(),
            },
          );
        },
      ),
    );
  }
}
