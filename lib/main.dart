import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductListingPage(),
    );
  }
}

class Product {
  final String name;
  final String description;
  final int price;
  final Color color;

  Product(this.name, this.description, this.price, this.color);
}

class ProductListingPage extends StatelessWidget {
  final List<Product> products = [
    Product("iPhone", "iPhone is the stylist phone ever", 1000, Colors.purple),
    Product("Pixel 1", "Pixel is the most featureful phone ever", 800, Colors.blue),
    Product(
        "Laptop", "Laptop is the most productive development tool", 2000, Colors.green),
    Product("Tablet", "Tablet is the most useful device for meeting", 1500,
        Colors.yellow.shade700),
    Product("Pendrive", "Pendrive is the stylist phone ever", 100, Colors.brown),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Listing"),
        backgroundColor: Colors.blue,
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                // Left colored box
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: p.color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    p.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(width: 10),

                // Right white card
                Expanded(
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(p.description),
                          SizedBox(height: 10),
                          Text(
                            "Price: ${p.price}",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}