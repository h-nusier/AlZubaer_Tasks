import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/home_screen.dart';
import 'package:smester_one_project/screens/login_screen.dart';
import '../../app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Timer( Duration(seconds: 4), () {
    //   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
    // });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.teal[700],
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              padding:  EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child:  CircleAvatar(
                backgroundImage: Image.asset('images/logo.jpg' ).image,
                radius: 75,
              ),
            ),
             SizedBox(height: 8),
            Text(
              'إدارة أموالك بسهولة وأمان',
              style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 22)
              ),
          ],
        ),
      ),
    );
  }
}
