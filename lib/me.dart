import 'package:dukaan_app/myaccount.dart';
import 'package:flutter/material.dart';

class Myself extends StatefulWidget {
  const Myself({super.key});

  @override
  State<Myself> createState() => _MyselfState();
}

class _MyselfState extends State<Myself> {
  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      appBar: AppBar(
        title: const Text(
          'My Account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 11, 20, 28),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(screenWidth * 0.04), // Responsive padding
              child: Center(
                child: CircleAvatar(
                  backgroundImage: const ExactAssetImage('assets/hamza.jpg'),
                  radius: screenWidth * 0.2, // Responsive radius
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: screenWidth, // Set width to screen width
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: myaccount2.length,
                itemBuilder: (context, index) {
                  return meaccount2(context, myaccount2[index]);
                },
              ),
            ),
            SizedBox(
              width: screenWidth, // Set width to screen width
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: myaccount.length,
                itemBuilder: (context, index) {
                  return meaccount(context, myaccount[index]);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
