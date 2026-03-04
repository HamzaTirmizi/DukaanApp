import 'package:dukaan_app/widgets_and_classes.dart';
import 'package:flutter/material.dart';
import 'package:buttons_tabbar/buttons_tabbar.dart';

class Myshop extends StatefulWidget {
  const Myshop({super.key});

  @override
  State<Myshop> createState() => _MyshopState();
}

class _MyshopState extends State<Myshop> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 6,
      child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 11, 20, 28),
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text(
              'My WishList',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 25,
                letterSpacing: 1,
              ),
            ), 
            centerTitle: true,
            backgroundColor: const Color.fromARGB(255, 11, 20, 28),
            bottom: ButtonsTabBar(
                physics: const BouncingScrollPhysics(),                
                unselectedBackgroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 11, 20, 28),
                splashColor: const Color.fromARGB(255, 24, 41, 55) ,
                labelStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 4),
                buttonMargin: const EdgeInsets.only(left: 15, right: 25,top: 10,bottom: 14), 
                height: 70,              
                tabs: const [
                  Tab(text: 'All'),
                  Tab(text: 'Jacket'),
                  Tab(text: 'Shirt'),
                  Tab(text: 'Pant'),
                  Tab(text: 'Shoes'),
                  Tab(text: 'T-Shirt'),
                ]),
          ),
          body: TabBarView(
            physics: const BouncingScrollPhysics(),
            children: [
            ListView.builder(                          
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return myitems(context, items[index]);
                }),
            ListView.builder(               
                itemCount: jackets.length,
                itemBuilder: (context, index) {
                  return itemjackets(context,jackets[index]);
                }),
            ListView.builder(             
                itemCount: shirts.length,
              itemBuilder: (context, index) {
              return itemshirts(context,shirts[index]);
            }),
            ListView.builder(              
                itemCount: pants.length,
              itemBuilder: (context, index) {
              return itempants(context,pants[index]);
            }),
            ListView.builder(             
                itemCount: shoes.length,
              itemBuilder: (context, index) {
              return itemshoes(context,shoes[index]);
            }),
              ListView.builder(
                itemCount: tshirts.length,
              itemBuilder: (context, index) {
              return itemtshirts(context,tshirts[index]);
            }) 
          ])),
    );
  }
}
