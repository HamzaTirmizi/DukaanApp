import 'package:dukaan_app/page1.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
 const SplashScreen({super.key});
  @override
  SplashScreenState createState() =>
      SplashScreenState(); // Made the state class public
}

class SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const Mypage1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor:  Color.fromARGB(255, 11, 20, 28),
      body: Center(
        child: Text('MEN WEARS',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
        ),
        ),
      ),

    );
  }
}
