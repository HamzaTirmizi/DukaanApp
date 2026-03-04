// ignore_for_file: file_names

import 'package:flutter/material.dart';
import './item_details.dart';

class Cards {
  String text1;
  String text2;

  Cards({required this.text1, required this.text2});
}

List<Cards> cards = [
  Cards(text1: 'assets/image1.jpg', text2: 'Kurta\'s Summer Collection'),
  Cards(
      text1: 'assets/image2.jpg', text2: 'Men Hoodies and Jackets Collection'),
  Cards(text1: 'assets/image4.webp', text2: 'Men Three Piece Special Offers'),
  Cards(text1: 'assets/image5.jpg', text2: 'Men Jeans Jackets'),
];

Widget mycards(BuildContext context, Cards cardlist) {
  return Card(
    margin: EdgeInsets.fromLTRB(
      MediaQuery.of(context).size.width * 0.12, // left
      10, // top
      MediaQuery.of(context).size.width * 0.12, // right
      10, // bottom
    ),
    child: Column(
      children: [
        Image.asset(cardlist.text1),
        SizedBox(
          height: 60,
          child: Center(
            child: Text(
              cardlist.text2,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class Shopitems {
  String text1;
  String text2;
  String brand1;
  String price1;
  String brand2;
  String price2;

  Shopitems(
      {required this.text1,
      required this.text2,
      required this.brand1,
      required this.price1,
      required this.brand2,
      required this.price2});
}

List<Shopitems> items = [
  Shopitems(
      text1: 'assets/pic-1.jpg',
      text2: 'assets/pic-2.jpg',
      brand1: 'Three Piece Suit',
      price1: 'RS/-17000',
      brand2: 'Outfitters T-Shirt',
      price2: 'RS/-3300'),
  Shopitems(
      text1: 'assets/pic-3.jpg',
      text2: 'assets/pic-4.jpg',
      brand1: 'Alkaram Shirt',
      price1: 'RS/-4500',
      brand2: 'Deny Hoodie',
      price2: 'RS/-6500'),
  Shopitems(
      text1: 'assets/pic-5.jpg',
      text2: 'assets/pic-6.jpg',
      brand1: 'Denizen Blue Jeans',
      price1: 'RS/-6000',
      brand2: 'YY Boxers Short',
      price2: 'RS/-4500'),
  Shopitems(
      text1: 'assets/pic-7.jpg',
      text2: 'assets/pic-8.jpg',
      brand1: 'Levi\'s T-Shirt',
      price1: 'RS/-5200',
      brand2: 'Jeans Jacket',
      price2: 'RS/-7800'),
];

Widget myitems(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment:
        MainAxisAlignment.spaceEvenly, // Adjust the spacing between items
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight *
                    0.22, // Adjusting the height based on the screen size
                width: screenWidth *
                    0.4, // Adjusting the width based on the screen size
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04, // Adjusting text size
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}

// jackets
List<Shopitems> jackets = [
  Shopitems(
      text1: 'assets/jackets/pic-14.jpg',
      text2: 'assets/jackets/pic-10.jpg',
      brand1: 'Leather Jacket',
      price1: 'RS/-6500',
      brand2: 'Leather Jacket',
      price2: 'RS/-9450'),
  Shopitems(
      text1: 'assets/jackets/pic-11.jpg',
      text2: 'assets/jackets/pic-12.jpg',
      brand1: 'Jeans Jacket',
      price1: 'RS/-7200',
      brand2: 'ManQ T Jacket',
      price2: 'RS/-6900'),
  Shopitems(
      text1: 'assets/jackets/pic-13.jpg',
      text2: 'assets/jackets/pic-9.jpg',
      brand1: 'Denizen Jacket',
      price1: 'RS/-7999',
      brand2: 'Levi\'s Jacket',
      price2: 'RS/-9200'),
  Shopitems(
      text1: 'assets/jackets/pic-15.jpg',
      text2: 'assets/jackets/pic-16.jpg',
      brand1: 'Denizen Leather Jacket',
      price1: 'RS/-10500',
      brand2: 'Nike Jacket',
      price2: 'RS/-8750'),
];

Widget itemjackets(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}

// shirts

List<Shopitems> shirts = [
  Shopitems(
      text1: 'assets/shirts/pic-17.jpg',
      text2: 'assets/shirts/pic-18.jpg',
      brand1: 'Levi\'s Beach Shirt',
      price1: 'RS/-5200',
      brand2: 'Polo Party Shirt',
      price2: 'RS/-4700'),
  Shopitems(
      text1: 'assets/shirts/pic-19.jpg',
      text2: 'assets/shirts/pic-20.jpg',
      brand1: 'Hermes Check Shirt',
      price1: 'RS/-6200',
      brand2: 'Beach Party Shirt',
      price2: 'RS/-4900'),
  Shopitems(
      text1: 'assets/shirts/pic-21.jpg',
      text2: 'assets/shirts/pic-22.jpg',
      brand1: 'Gucci Plain Shirt',
      price1: 'RS/-6400',
      brand2: 'Louis Vuitton B Shirt',
      price2: 'RS/-5500'),
  Shopitems(
      text1: 'assets/pic-2.jpg',
      text2: 'assets/shirts/pic-24.jpg',
      brand1: 'Outfitters T-Shirt',
      price1: 'RS/-3300',
      brand2: 'Black Plain Shirt',
      price2: 'RS/-6100')
];

Widget itemshirts(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight *
                    0.22, // Adjust the height based on screen size
                width:
                    screenWidth * 0.4, // Adjust the width based on screen size
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth *
                        0.04, // Adjust text size based on screen size
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}

// pants

List<Shopitems> pants = [
  Shopitems(
      text1: 'assets/pants/pic-28.jpg',
      text2: 'assets/pants/pic-26.jpg',
      brand1: 'Denizen Blue Jeans',
      price1: 'RS/-7200',
      brand2: 'Pepe Jeans Black',
      price2: 'RS/-6900'),
  Shopitems(
      text1: 'assets/pants/pic-27.jpg',
      text2: 'assets/pants/pic-32.jpg',
      brand1: 'Chen one Jeans',
      price1: 'RS/-5800',
      brand2: 'Levi\'s Jeans',
      price2: 'RS/-4700'),
  Shopitems(
      text1: 'assets/pants/pic-31.jpg',
      text2: 'assets/pants/pic-29.jpg',
      brand1: 'Chen one Party Jeans',
      price1: 'RS/-6000',
      brand2: 'Wrangler\'s Baggy Jeans',
      price2: 'RS/-8500'),
  Shopitems(
      text1: 'assets/pants/pic-30.jpg',
      text2: 'assets/pants/pic-25.jpg',
      brand1: 'Wrangler Denim Jeans',
      price1: 'RS/-7000',
      brand2: 'Pepe Stretchable Jeans',
      price2: 'RS/-9000'),
];

Widget itempants(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22, // Height responsive to screen size
                width: screenWidth * 0.4, // Width responsive to screen size
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04, // Responsive text size
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}

// shoes

List<Shopitems> shoes = [
  Shopitems(
      text1: 'assets/shoes/pic-33.jpg',
      text2: 'assets/shoes/pic-34.jpg',
      brand1: 'Bally White Boots',
      price1: 'RS/-9500',
      brand2: 'BC Brown Boots',
      price2: 'RS/-10500'),
  Shopitems(
      text1: 'assets/shoes/pic-36.jpg',
      text2: 'assets/shoes/pic-40.jpg',
      brand1: 'Crocs Joggers',
      price1: 'RS/-7200',
      brand2: 'Sketcher\'s Chappals',
      price2: 'RS/-4900'),
  Shopitems(
      text1: 'assets/shoes/pic-37.jpg',
      text2: 'assets/shoes/pic-35.jpg',
      brand1: 'Bally Basic Shoes',
      price1: 'RS/-5000',
      brand2: 'Addidas Joggers',
      price2: 'RS/-9000'),
  Shopitems(
      text1: 'assets/shoes/pic-38.jpg',
      text2: 'assets/shoes/pic-39.jpg',
      brand1: 'Converse Footwear',
      price1: 'RS/-7500',
      brand2: 'Puma Basic Footwear',
      price2: 'RS/-5400'),
];

Widget itemshoes(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22, // Adjust height responsively
                width: screenWidth * 0.4, // Adjust width responsively
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize:
                        screenWidth * 0.04, // Adjust text size responsively
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize:
                        screenWidth * 0.04, // Adjust text size responsively
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}

// T-Shirts
List<Shopitems> tshirts = [
  Shopitems(
      text1: 'assets/t-shirts/pic-41.jpg',
      text2: 'assets/t-shirts/pic-42.jpg',
      brand1: 'TH Green T-shirt',
      price1: 'RS/-4300',
      brand2: 'Levi\'s Plain T-shirt',
      price2: 'RS/-5500'),
  Shopitems(
      text1: 'assets/t-shirts/pic-43.jpg',
      text2: 'assets/t-shirts/pic-44.jpg',
      brand1: 'Hugo Boss T-shirt',
      price1: 'RS/-6000',
      brand2: 'Uniqlo Plain T-shirt',
      price2: 'RS/-4500'),
  Shopitems(
      text1: 'assets/t-shirts/pic-45.jpg',
      text2: 'assets/t-shirts/pic-46.jpg',
      brand1: 'Allen Solly',
      price1: 'RS/-7500',
      brand2: 'J.Crew Print Shirt',
      price2: 'RS/-8600'),
  Shopitems(
      text1: 'assets/t-shirts/pic-47.jpg',
      text2: 'assets/t-shirts/pic-48.jpg',
      brand1: 'TH Check Shirt',
      price1: 'RS/-4500',
      brand2: 'Hugo Boss Party T-shirt',
      price2: 'RS/-3900'),
];

Widget itemtshirts(BuildContext context, Shopitems itemno_) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text1,
                        b: itemno_.brand1,
                        p: itemno_.price1,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.03, screenHeight * 0.03,
              screenWidth * 0.01, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22, // Adjust height responsively
                width: screenWidth * 0.4, // Adjust width responsively
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text1),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize:
                        screenWidth * 0.04, // Adjust text size responsively
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price1,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize:
                        screenWidth * 0.04, // Adjust text size responsively
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Itemdetails(
                        t: itemno_.text2,
                        b: itemno_.brand2,
                        p: itemno_.price2,
                      )));
        },
        child: Card(
          margin: EdgeInsets.fromLTRB(screenWidth * 0.01, screenHeight * 0.03,
              screenWidth * 0.03, screenHeight * 0.03),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.01),
                height: screenHeight * 0.22,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(itemno_.text2),
                    fit: BoxFit.scaleDown,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(itemno_.brand2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
              Text(itemno_.price2,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.04,
                  )),
              SizedBox(height: screenHeight * 0.005),
            ],
          ),
        ),
      ),
    ],
  );
}


// Item Detail

