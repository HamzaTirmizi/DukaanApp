import 'package:dukaan_app/signup.dart';
import 'package:flutter/material.dart';

class Mypage1 extends StatelessWidget {
  const Mypage1({super.key});

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Container
            Container(
              color: Colors.white,
              height: screenheight *
                  0.4, // Set height proportional to screen height
              width:
                  screenwidth * 0.8, // Set width proportional to screen width
              margin: EdgeInsets.fromLTRB(
                screenwidth * 0.1, // Dynamic horizontal margin
                screenheight * 0.08, // Dynamic vertical margin (top)
                screenwidth * 0.1,
                screenheight * 0.02, // Dynamic vertical margin (bottom)
              ),
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Image.asset('assets/ss1.png'),
            ),
            const SizedBox(height: 10),

            // Title Text
            SizedBox(
              width: screenwidth,
              child: Center(
                child: Text(
                  'Seamless Shopping Experience',
                  style: TextStyle(
                    fontSize: screenwidth * 0.06, // Scaled font size
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Description Text
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenwidth * 0.05, // Horizontal padding scaled
                vertical: screenheight * 0.015, // Vertical padding scaled
              ),
              child: const Center(
                child: Text(
                  'You\'ll have a good Shopping Experience here. There are a lot of Seasons collections and offers. You can get the best offers from top brands as well.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Dots and Next Button
            SizedBox(
              width: screenwidth,
              child: Padding(
                padding: EdgeInsets.only(
                  left: screenwidth * 0.4, // Adjust according to screen size
                  top: screenheight * 0.03,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 5,
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    const CircleAvatar(
                      radius: 5,
                      backgroundColor: Color.fromARGB(255, 125, 121, 121),
                    ),
                    const SizedBox(width: 8),
                    const CircleAvatar(
                      radius: 5,
                      backgroundColor: Color.fromARGB(255, 125, 121, 121),
                    ),
                    SizedBox(width: screenwidth * 0.15),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: screenwidth * 0.07, // Scaled radius
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Mypage2(),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.arrow_forward,
                          size: screenwidth * 0.08, // Scaled icon size
                          color: Colors.black,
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
}

class Mypage2 extends StatelessWidget {
  const Mypage2({super.key});

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Container
            Container(
              color: Colors.white,
              height:
                  screenheight * 0.4, // Scaled height based on screen height
              width: screenwidth * 0.8, // Scaled width based on screen width
              margin: EdgeInsets.fromLTRB(
                screenwidth * 0.1, // Horizontal margin
                screenheight * 0.08, // Top margin
                screenwidth * 0.1, // Horizontal margin
                screenheight * 0.02, // Bottom margin
              ),
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Image.asset('assets/ss2.png'),
            ),
            const SizedBox(height: 10),

            // Title Text
            SizedBox(
              width: screenwidth,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                      screenwidth * 0.04, // Dynamic horizontal padding
                      0,
                      screenwidth * 0.04,
                      0),
                  child: Text(
                    'Wishlist where fashion Dream begins',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: screenwidth * 0.06, // Responsive font size
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Description Text
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenwidth * 0.05, // Responsive padding
                vertical: screenheight * 0.02,
              ),
              child: Text(
                'It\'s a dream shop for Everyone. Here you can buy your dream items at lovable prices. There are many options like Shirts, Jackets, Shoes, etc.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenwidth * 0.045, // Responsive font size
                  color: Colors.white,
                ),
              ),
            ),

            // Navigation Dots and Buttons
            Padding(
              padding: EdgeInsets.only(
                top: screenheight * 0.03,
                left: screenwidth * 0.1,
                right: screenwidth * 0.1,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: screenwidth * 0.07, // Responsive size
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: screenwidth * 0.08, // Responsive icon size
                      ),
                    ),
                  ),
                 const Row(
                    children: [
                       CircleAvatar(
                        radius: 5,
                        backgroundColor: Color.fromARGB(255, 125, 121, 121),
                      ),
                       SizedBox(width: 8),
                       CircleAvatar(
                        radius: 5,
                        backgroundColor: Colors.white,
                      ),
                       SizedBox(width: 8),
                       CircleAvatar(
                        radius: 5,
                        backgroundColor: Color.fromARGB(255, 125, 121, 121),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: screenwidth * 0.07, // Responsive size
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Mypage3()),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward,
                        size: screenwidth * 0.08, // Responsive icon size
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Mypage3 extends StatelessWidget {
  const Mypage3({super.key});

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Container
            Container(
              color: Colors.white,
              height:
                  screenheight * 0.4, // Scaled height based on screen height
              width: screenwidth * 0.8, // Scaled width based on screen width
              margin: EdgeInsets.fromLTRB(
                screenwidth * 0.1, // Horizontal margin
                screenheight * 0.08, // Top margin
                screenwidth * 0.1, // Horizontal margin
                screenheight * 0.02, // Bottom margin
              ),
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Image.asset('assets/ss3.png'),
            ),
            const SizedBox(height: 10),

            // Title Text
            SizedBox(
              width: screenwidth,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenwidth * 0.05, // Horizontal padding
                  ),
                  child: Text(
                    'Your Items Details',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: screenwidth * 0.06, // Responsive font size
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Description Text
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenwidth * 0.05, // Responsive horizontal padding
                vertical: screenheight * 0.02,
              ),
              child: Text(
                'Here you can easily find your items on your demandable scenarios like Size, Color, Brand. Each and every detail of items is available.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenwidth * 0.045, // Responsive font size
                  color: Colors.white,
                ),
              ),
            ),

            // Navigation Dots and Buttons
            Padding(
              padding: EdgeInsets.only(
                top: screenheight * 0.03,
                left: screenwidth * 0.1,
                right: screenwidth * 0.1,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: screenwidth * 0.07, // Responsive size
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: screenwidth * 0.08, // Responsive icon size
                      ),
                    ),
                  ),
                 const Row(
                    children:  [
                      CircleAvatar(
                        radius: 5,
                        backgroundColor: Color.fromARGB(255, 125, 121, 121),
                      ),
                      SizedBox(width: 8),
                      CircleAvatar(
                        radius: 5,
                        backgroundColor: Color.fromARGB(255, 125, 121, 121),
                      ),
                      SizedBox(width: 8),
                      CircleAvatar(
                        radius: 5,
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: screenwidth * 0.07, // Responsive size
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Mypage4()),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward,
                        size: screenwidth * 0.08, // Responsive icon size
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Mypage4 extends StatelessWidget {
  const Mypage4({super.key});

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    // Precache images to optimize loading
    precacheImage(const AssetImage('assets/sp2.jpg'), context);
    precacheImage(const AssetImage('assets/sp5.jpg'), context);
    precacheImage(const AssetImage('assets/sp1.jpg'), context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      body: SingleChildScrollView(
        child: SizedBox(
          width: screenwidth,
          child: Column(
            children: [
              // Image Row
              Padding(
                padding: EdgeInsets.fromLTRB(
                  screenwidth * 0.05, // Left margin
                  screenheight * 0.05, // Top margin
                  screenwidth * 0.03, // Right margin
                  10,
                ),
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/sp2.jpg',
                        width: screenwidth * 0.4, // Responsive width
                        height: screenheight * 0.35, // Responsive height
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(65),
                          child: Image.asset(
                            'assets/sp5.jpg',
                            width: screenwidth * 0.42, // Responsive width
                            height: screenheight * 0.25, // Responsive height
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(85),
                          child: Image.asset(
                            'assets/sp1.jpg',
                            width: screenwidth * 0.35, // Responsive width
                            height: screenheight * 0.35, // Responsive height
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Title Text
              Padding(
                padding: EdgeInsets.fromLTRB(
                  screenwidth * 0.05, // Left margin
                  10,
                  screenwidth * 0.03, // Right margin
                  10,
                ),
                child: Center(
                  child: Text(
                    'The Fashion App That Makes You Look Your Best',
                    style: TextStyle(
                      fontSize: screenwidth * 0.065, // Responsive font size
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              // Button Container
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenwidth * 0.1, // Horizontal padding
                  vertical: screenheight * 0.03, // Vertical padding
                ),
                child: Container(
                  color: Colors.white,
                  height: screenheight * 0.06, // Responsive height
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Mysignup()),
                      );
                    },
                    child: Text(
                      'Let\'s Get Started',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 11, 20, 28),
                        fontSize: screenwidth * 0.045, // Responsive font size
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
