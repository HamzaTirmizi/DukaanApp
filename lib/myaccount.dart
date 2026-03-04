import 'package:dukaan_app/myprofile.dart';
import 'package:flutter/material.dart';

class Account {
  String text1;
  String text2;
  Account({required this.text1, required this.text2});
}

List<Account> myaccount = [
  Account(text1: 'Icons.notifications', text2: 'Notifications'),
  Account(text1: 'Icons.stars_sharp', text2: 'My Orders'),
  Account(text1: 'Icons.', text2: 'My Cart'),
  Account(text1: 'Icons.chat_outlined', text2: 'My Chats'),
  Account(text1: 'Icons.', text2: 'History'),
  Account(text1: 'Icons.account_circle_outlined', text2: 'Account Status'),
  Account(text1: 'Icons.help', text2: 'Help'),
  Account(text1: 'Icons.settings', text2: 'Settings'),
];

Widget meaccount(BuildContext context, Account itemno_) {
  return InkWell(
    onTap: () {},
    splashColor: const Color.fromARGB(255, 212, 206, 206),
    child: Card(
      margin: const EdgeInsets.only(top: 5, bottom: 7),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(25, 18, 0, 18), // Responsive padding
        child: Row(
          children: [
            SizedBox(
              width: 0.4 *
                  MediaQuery.of(context).size.width, // 40% of screen width
              child: Text(
                itemno_.text2,
                style: const TextStyle(
                  color: Color.fromARGB(255, 11, 20, 28),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Spacer(), // Automatically occupies the remaining space
            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    ),
  );
}

List<Account> myaccount2 = [
  Account(text1: 'Icons.', text2: 'My Profile'),
];

Widget meaccount2(BuildContext context, Account itemno_) {
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Myprofile()),
      );
    },
    splashColor: const Color.fromARGB(255, 212, 206, 206),
    child: Card(
      margin: const EdgeInsets.only(top: 5, bottom: 7),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(25, 18, 0, 18), // Responsive padding
        child: Row(
          children: [
            Expanded(
              child: Text(
                itemno_.text2,
                style: const TextStyle(
                  color: Color.fromARGB(255, 11, 20, 28),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: const Color.fromARGB(255, 11, 20, 28),
              size: MediaQuery.of(context).size.width *
                  0.05, // Responsive icon size
            ),
          ],
        ),
      ),
    ),
  );
}
