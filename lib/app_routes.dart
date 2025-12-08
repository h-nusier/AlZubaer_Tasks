import 'package:flutter/material.dart';
import 'screens/cards_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
 import 'screens/home_screen.dart';
// import 'screens/transfer_screen.dart';
// import 'screens/profile_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const cards = '/cards';
 // static const transfer = '/transfer';
 // static const profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
     home: (context) => const HomeScreen(),
     cards: (context) => const CardsScreen(),
    // transfer: (context) => const TransferScreen(),
    // profile: (context) => const ProfileScreen(),
  };
}
