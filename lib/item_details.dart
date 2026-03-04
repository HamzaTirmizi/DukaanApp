import 'package:flutter/material.dart';
import './bottomsheet.dart';

class Itemdetails extends StatelessWidget {
  const Itemdetails(
      {required this.t,required this.b,required this.p,super.key});

  final String t;
  final String b;
  final String p;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 20, 28),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 11, 20, 28),
        centerTitle: true,
        title: const Text(
          'Item Detail',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        leading: Builder(builder: (BuildContext context) {
          return IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_outlined,
                color: Colors.white,
              ));
        }),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          if (t.isNotEmpty)
            Container(
              height: MediaQuery.of(context).size.height * 0.4,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(t),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          if (b.isNotEmpty && p.isNotEmpty)
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 20, 15, 5),
                  child: Row(children: [
                    const Text(
                      'PRODUCT :',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15)),
                      padding: const EdgeInsets.fromLTRB(25, 10, 25, 10),
                      child: Text(
                        b,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 11, 20, 28),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                  child: Row(children: [
                    const Text(
                      'PRICE :',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 40),
                    Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15)),
                      padding: const EdgeInsets.fromLTRB(26, 10, 25, 10),
                      child: Text(
                        p,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 11, 20, 28),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.05,
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(10, 14, 10, 0),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(5, 1, 5, 1),
                    child: Text(
                      'Product Detail : ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.1,
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(10, 3, 10, 14),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(5, 1, 5, 1),
                    child: Text(
                      'The product is made up of Cotton and also available in different options as well. The product is also available in different colors and sizes as well.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.05,
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(10, 0, 10, 13),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(5, 1, 5, 1),
                    child: Text(
                      'Select Size',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    const SizedBox(width: 18),
                    Container(
                      height: 24,
                      width: 24,
                      color: const Color.fromARGB(255, 11, 20, 28),
                      child: const Center(
                        child: Text(
                          'S',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 24,
                      width: 24,
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'M',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 24,
                      width: 24,
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'L',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 24,
                      width: 26,
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'XL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 24,
                      width: 39,
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'XXL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      height: 24,
                      width: 51,
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'XXXL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.05,
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(10, 14, 10, 14),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(5, 1, 5, 1),
                    child: Text(
                      'Select Color',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Row(
                  children: [
                    SizedBox(width: 18),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color.fromARGB(255, 68, 135, 251),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 203, 60, 50),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color.fromARGB(255, 133, 203, 53),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color.fromARGB(255, 235, 219, 219),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color.fromARGB(255, 108, 52, 95),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color.fromARGB(255, 198, 167, 54),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(50, 30, 15, 30),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          bottomsheet_(
                            context,
                            t,
                            b,
                            p,
                          );
                        },
                        label: const Text('Add to Cart'),
                        icon: const Icon(Icons.add_shopping_cart),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(15, 30, 40, 30),
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        label: const Text('Buy It'),
                        icon: const Icon(Icons.shopping_cart),
                      ),
                    )
                  ],
                )
              ],
            ),

          ]  // it ends here
        ),
      ),
    );
  }
}






