import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'screens/home_page.dart';
import 'screens/map_page.dart';
import 'screens/task_page.dart';
import 'screens/add_task.dart';
import 'screens/settings_page.dart';
import 'screens/notifications_page.dart';
import 'screens/cropdata.dart';
import 'screens/calender_page.dart';
import 'screens/weather_page.dart';
import 'screens/mapping.dart';
import 'screens/login_page.dart';
import 'screens/signup_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Check for existing JWT access token
  const storage = FlutterSecureStorage();
  final token = await storage.read(key: 'access');
  final initialRoute = token != null ? '/' : '/login';

  runApp(OrefoxApp(initialRoute: initialRoute));
}

class OrefoxApp extends StatelessWidget {
  final String initialRoute;

  const OrefoxApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orefox Farm Planting App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF7F8F9),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0.5,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: initialRoute,
      routes: {
        '/': (ctx) => const HomePage(),
        '/login': (ctx) => const LoginScreen(),
        '/signup': (ctx) => const SignUpScreen(),
        '/map': (ctx) => const MapPage(),
        '/mapping': (ctx) => const MappingPage(),
        '/tasks': (ctx) => const TaskPage(),
        '/add': (ctx) => const AddTaskPage(),
        '/settings': (ctx) => const SettingsPage(),
        '/notifications': (ctx) => const NotificationsPage(),
        '/cropdata': (ctx) => const CropDataPage(),
        '/calendar': (ctx) => const CalendarPage(),
        '/weather': (ctx) => const WeatherPage(),
      },
    );
  }
}
