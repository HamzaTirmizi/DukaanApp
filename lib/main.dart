
import 'package:dukaan_app/page1.dart';
import 'package:dukaan_app/splash_screen.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'Splash',
    routes: {
      'Splash': (context) => const SplashScreen(),
      'Page 1': (context) => const Mypage1(),
    },
  ));
}
