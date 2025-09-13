import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_user_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Route App',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF24344E),
        fontFamily: 'Roboto',
      ),
      initialRoute:SplashScreen.routeName ,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        AddUserScreen.routeName: (_) => const AddUserScreen(),
      },
    );
  }
}
