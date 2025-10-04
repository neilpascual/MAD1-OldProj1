import 'package:assignment_1/add_cart.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Assignment1());
}

class Assignment1 extends StatelessWidget {
  const Assignment1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          Icon(Icons.shopping_cart_outlined),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi Helen,'),
            SizedBox(height: 5),
            Text(
              "What's today's taste?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Almonds"),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Cashews"),
                  ],
                ),
                Spacer(),
                Icon(Icons.search, size: 50),
              ],
            ),
            SizedBox(height: 20),
            // Product row with image and details
            Row(
              children: [
                SizedBox(
                  width: 300, // Adjust width as needed
                  height: 300, // Adjust height as needed
                  child: Image.network(
                    "https://images.apollo247.in/pub/media/catalog/product/h/a/hap0083.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 20), // Space between image and details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Healthy Nuts Mix", // Product Name
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "\$12.99", // Product Price
                        style: TextStyle(fontSize: 16, color: Colors.green),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context)
                              .push(MaterialPageRoute(builder: (context) {
                            return ProductDetailScreen();
                          }));
                        },
                        child: Text("Add to Cart"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Almonds"),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Cashews"),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Cashews"),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: Image.network(
                          "https://png.pngtree.com/png-clipart/20230812/original/pngtree-dry-fruit-web-icon-food-vector-picture-image_10460518.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Cashews"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
