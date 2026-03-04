import 'package:dukaan_app/widgets_and_classes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Myhome extends StatefulWidget {
  const Myhome({super.key});

  @override
  State<Myhome> createState() => _MyhomeState();
}

class _MyhomeState extends State<Myhome> {
  @override
  Widget build(BuildContext context) {
    // Getting screen size for responsiveness
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(screenWidth * 0.08, screenHeight * 0.08, screenWidth * 0.07, screenHeight * 0.02),
              child: const Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        'Location',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                       SizedBox(height: 3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                           Icon(
                            Icons.location_on,
                            color: Color.fromARGB(255, 217, 245, 185),
                          ),
                           SizedBox(width: 2),
                           Text(
                            'New York, USA',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                   CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(
                      CupertinoIcons.bell_fill,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(screenWidth * 0.06, screenHeight * 0.02, screenWidth * 0.06, screenHeight * 0.03),
              child: TextFormField(
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'Search',
                      fillColor: Colors.white70,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                      ))),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(left: screenWidth * 0.05, right: screenWidth * 0.03),
                    height: screenHeight * 0.25,
                    width: screenWidth * 0.8,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage('assets/adds/add-1.jpg'),
                      fit: BoxFit.cover,
                    )),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: screenWidth * 0.03, right: screenWidth * 0.03),
                    height: screenHeight * 0.25,
                    width: screenWidth * 0.8,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage('assets/adds/add-2.webp'),
                      fit: BoxFit.cover,
                    )),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: screenWidth * 0.03, right: screenWidth * 0.05),
                    height: screenHeight * 0.25,
                    width: screenWidth * 0.8,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage('assets/adds/add-3.jpg'),
                      fit: BoxFit.cover,
                    )),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.08, vertical: screenHeight * 0.03),
              child: const Row(
                children: [
                   Text(
                    'Category',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                   Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.06, vertical: screenHeight * 0.005),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                         CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 25,
                          child: Center(child: Icon(FontAwesomeIcons.shirt)),
                        ),
                         SizedBox(height: 5),
                         Text(
                          'T-Shirt',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                         CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 25,
                          child: Center(child: Icon(FontAwesomeIcons.hatCowboy)),
                        ),
                         SizedBox(height: 5),
                         Text(
                          'Hats',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                         CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 25,
                          child: Center(child: Icon(FontAwesomeIcons.shoePrints)),
                        ),
                         SizedBox(height: 5),
                         Text(
                          'Shoes',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                         CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 25,
                          child: Center(child: Icon(FontAwesomeIcons.shirtsinbulk)),
                        ),
                         SizedBox(height: 5),
                         Text(
                          'Brands',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.08, vertical: screenHeight * 0.03),
              child: Row(
                children: [
                  const Text(
                    'Flash Sale',
                    style: TextStyle(
                      fontSize: 21,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 const Spacer(),
                  const Text(
                    'Closing in :',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    color: const Color.fromARGB(255, 192, 241, 193),
                    child: const Text(
                      '02',
                      style: TextStyle(
                        color: Color.fromARGB(255, 11, 20, 28),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Text(
                    ':',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    color: const Color.fromARGB(255, 192, 241, 193),
                    child: const Text(
                      '11',
                      style: TextStyle(
                        color: Color.fromARGB(255, 11, 20, 28),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Text(
                    ':',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    color: const Color.fromARGB(255, 192, 241, 193),
                    child: const Text(
                      '53',
                      style: TextStyle(
                        color: Color.fromARGB(255, 11, 20, 28),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
  physics: const NeverScrollableScrollPhysics(),
  shrinkWrap: true,
  itemCount: cards.length,
  itemBuilder: (context, index) {
    return mycards(context, cards[index]); // Pass context here
  },
),

          ],
        ),
      ),
    );
  }
}
