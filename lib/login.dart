import 'package:dukaan_app/screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:dukaan_app/signup.dart';

class Mylogin extends StatefulWidget {
  const Mylogin({super.key});

  @override
  State<Mylogin> createState() => _MyloginState();
}

class _MyloginState extends State<Mylogin> {
  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.08, screenHeight * 0.1, screenWidth * 0.08, screenHeight * 0.06),
              child: const Column(
                children: [
                  Text(
                    'Sign In',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'fonts/ShadowsIntoLight-Regular.ttf',
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: Text(
                      'Hi! Welcome back, You\'ve been missed',
                      style: TextStyle(
                        color: Color.fromARGB(179, 255, 255, 255),
                        fontSize: 15,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.1, screenHeight * 0.03, screenWidth * 0.1, screenHeight * 0.03),
              margin: EdgeInsets.only(top: screenHeight * 0.03),
              child: Column(
                children: <Widget>[
                  TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.white70,
                      filled: true,
                      hintText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      fillColor: Colors.white70,
                      filled: true,
                      hintText: 'Password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Padding(
                      padding: EdgeInsets.only(left: screenWidth * 0.45),
                      child: const Text(
                        'Forget Password ?',
                        style: TextStyle(
                          color: Color.fromARGB(179, 255, 255, 255),
                        ),
                      )),
                  SizedBox(height: screenHeight * 0.04),
                  SizedBox(
                    height: screenHeight * 0.07,
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Screen()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 216, 243, 186),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                          ),
                        )),
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 6),
                      const Text(
                        'Don\'t have an account ',
                        style: TextStyle(
                          color: Color.fromARGB(179, 255, 255, 255),
                        ),
                      ),
                      TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Mysignup()));
                          },
                          child: const Text(
                            'Sign up',
                            style: TextStyle(),
                          )),
                    ],
                  ),
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: 65,
                      ),
                      child: Text(
                        'or sign in with',
                        style: TextStyle(
                          color: Color.fromARGB(179, 255, 255, 255),
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.04),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.all(screenWidth * 0.08),
                          child: const FaIcon(
                            FontAwesomeIcons.apple,
                            size: 40,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.all(screenWidth * 0.08),
                          child: const FaIcon(
                            FontAwesomeIcons.google,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.all(screenWidth * 0.08),
                          child: const FaIcon(
                            FontAwesomeIcons.facebook,
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
