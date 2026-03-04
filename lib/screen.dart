import 'package:dukaan_app/home.dart';
import 'package:dukaan_app/shopping.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dukaan_app/me.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
 
   List<Widget> screenlist_ = const [
    Myhome(),
    Myshop(),
    Myself(),
  ]; 
  int indexno_ = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: indexno_,
        children : screenlist_,
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 12, 34, 55),
          unselectedItemColor: const Color.fromARGB(255, 40, 71, 96),
          selectedItemColor: Colors.blue,
          showUnselectedLabels: false,
          onTap: (index) {
            setState(() {
              indexno_ = index;
            });
          },
          currentIndex: indexno_,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house_fill), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cart_fill_badge_plus), label: 'Shop'),
            BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person_fill), label: 'Me'),
          ]),
    );
  }
}


