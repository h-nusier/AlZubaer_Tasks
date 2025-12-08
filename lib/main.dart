import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/cards_screen.dart';
import 'package:smester_one_project/screens/splash_screen.dart';
import 'app_routes.dart';


void main() {
  runApp(const BankingApp());
}

class BankingApp extends StatelessWidget {
  const BankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (context,child){
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      title: 'Banking UI App',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      // initialRoute: AppRoutes.cards,
      // routes: AppRoutes.routes,
    );
  }
}
