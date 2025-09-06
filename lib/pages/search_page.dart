import 'package:flutter/material.dart';

// Dummy cart & wishlist global
List<Map<String, dynamic>> cart = [];
List<Map<String, dynamic>> wishlist = [];

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final List<Map<String, dynamic>> _products = [
    {
      "name": "Shoes",
      "price": 250000,
      "image": "assets/shoes1.png",
      "desc": "Comfortable running shoes made from high quality materials.",
      "category": "Nike"
    },
    {
      "name": "Shoes",
      "price": 150000,
      "image": "assets/shoes2.png",
      "desc": "Cotton T-Shirt suitable for casual wear and sports.",
      "category": "Fashion"
    },
    {
      "name": "Shoes",
      "price": 350000,
      "image": "assets/shoes3.png",
      "desc": "Latest smartphone with great performance and camera.",
      "category": "Electronics"
    },
    {
      "name": "Shoes",
      "price": 500000,
      "image": "assets/shoes4.png",
      "desc": "Stylish wristwatch that fits any occasion.",
      "category": "Accessories"
    },
    {
      "name": "Shoes",
      "price": 1500000,
      "image": "assets/shoes5.png",
      "desc": "High performance laptop suitable for work and gaming.",
      "category": "Electronics"
    },
    {
      "name": "Shoes",
      "price": 800000,
      "image": "assets/shoes6.png",
      "desc": "Comfortable ergonomic chair for home or office.",
      "category": "Furniture"
    },
  ];

  String query = "";
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final filtered = _products.where((p) {
      final matchesQuery =
          p["name"].toLowerCase().contains(query.toLowerCase());
      final matchesCategory =
          selectedCategory == "All" || p["category"] == selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Search Products"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          // Categories
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (var cat in [
                  "All",
                  "Nike",
                  "Adidas",
                  "Puma",
                  "Reebok",
                ])
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = cat;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: selectedCategory == cat
                            ? Colors.redAccent
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: selectedCategory == cat
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Results
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text("No products found"),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final product = filtered[index];
                      final isFav = wishlist.contains(product);

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(12)),
                                    child: Image.asset(
                                      product["image"],
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (isFav) {
                                            wishlist.remove(product);
                                          } else {
                                            wishlist.add(product);
                                          }
                                        });
                                      },
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          Icons.favorite,
                                          color:
                                              isFav ? Colors.red : Colors.grey,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product["name"],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text("Rp ${product["price"]}",
                                      style:
                                          const TextStyle(color: Colors.green)),
                                  const SizedBox(height: 6),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.redAccent,
                                      minimumSize:
                                          const Size(double.infinity, 36),
                                    ),
                                    onPressed: () {
                                      if (!cart.contains(product)) {
                                        cart.add(product);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  "${product["name"]} added to cart!")),
                                        );
                                      }
                                    },
                                    child: const Text("Add to Cart"),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
