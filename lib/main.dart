import 'package:flutter/material.dart';
import 'package:medicinal1/AddMedicinePage.dart';
import 'package:medicinal1/DailyRemindersPage.dart';
import 'package:medicinal1/HomePage.dart';
import 'package:medicinal1/SettingsPage.dart';
import 'WelcomeScreen.dart';
import 'loginScreen.dart';
import 'indexpage.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'دوائي',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFE6E5E4),
            foregroundColor: Colors.white,
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: Color(0xFF536878),
          ),
        ),
        //  تعريف مسارات التنقل (Routes)
        initialRoute: '/',
        routes: {
          '/': (context) => const WelcomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/indexpage': (context) => Indexpage(userName: ''),
          '/settings': (context) => const SettingsPage(userName: ''),
          '/home': (context) => const HomePage(userName: ''),
          '/add_medicine': (context) => const AddMedicinePage(),
          '/reminders': (context) =>  const RemindersPage(),

        }
    );
  }
}
