import 'package:flutter/material.dart';

Future bottomsheet_(BuildContext context, String t, String b, String p) {
  // Get screen dimensions
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return showModalBottomSheet(
    context: context,
    builder: (context) => Container(
      color: const Color.fromARGB(255, 11, 20, 28),
      height: screenHeight * 0.5, // Responsive height
      child: Column(
        children: [
          // Header Row
          Container(
            margin: EdgeInsets.all(screenWidth * 0.02), // Responsive margin
            height: screenHeight * 0.1, // Responsive height
            width: double.infinity,
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(
                    screenWidth * 0.05,
                    screenHeight * 0.02,
                    screenWidth * 0.1,
                    screenHeight * 0.02,
                  ),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(
                    screenWidth * 0.05,
                    screenHeight * 0.02,
                    screenWidth * 0.02,
                    screenHeight * 0.02,
                  ),
                  child: const Text(
                    'My Cart',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Product Card
          if (t.isNotEmpty && b.isNotEmpty && p.isNotEmpty)
            Container(
              margin: EdgeInsets.all(screenWidth * 0.02), // Responsive margin
              height: screenHeight * 0.1, // Responsive height
              width: double.infinity,
              child: Card(
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: screenWidth * 0.02,
                          right: screenWidth * 0.02), // Responsive margin
                      height: screenHeight * 0.1, // Responsive height
                      width: screenHeight * 0.1, // Responsive width
                      child: Image.asset(
                        t,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: screenWidth * 0.4, // Responsive width
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(screenWidth * 0.02,
                                screenHeight * 0.02, screenWidth * 0.02, 3),
                            child: Text(
                              b,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            p,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.delete_forever_rounded,
                      color: Color.fromARGB(255, 11, 20, 28),
                      size: 30,
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Color.fromARGB(255, 11, 20, 28),
                          ),
                        ),
                        child: const Text(
                          'BUY',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
