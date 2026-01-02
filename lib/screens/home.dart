
import 'package:flutter/material.dart';
import '../data/products.dart';
import '../models/product.dart';

class HomeScreen extends StatefulWidget {
  final List<Product> cart;
  final List<Product> wishlist;

  const HomeScreen({
    super.key,
    required this.cart,
    required this.wishlist,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where(
          (p) => p.name.toLowerCase().contains(searchText.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('boho.',style: TextStyle(fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 56, 24, 12),fontSize: 26,),)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search clothes',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() => searchText = value);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,
//              
// }
itemBuilder: (context, index) {
  final product = filteredProducts[index];
  return Card(
    // Increased vertical margin to 15 to give cards more breathing room
    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15), 
    elevation: 3,
    child: Padding(
      padding: const EdgeInsets.all(16.0), // Added internal padding for a "bigger" feel
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. INCREASED IMAGE SIZE
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              product.image,
              width: 80,  // Increased from 50 to 80
              height: 80, // Increased to 80
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.broken_image, size: 80),
            ),
          ),
          const SizedBox(width: 20), // More space between image and text

          // 2. INCREASED TEXT SIZE & LAYOUT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 20, // Bigger Title
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Rs ${product.price}',
                  style: const TextStyle(
                    fontSize: 18, // Bigger Price
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // 3. ACTION BUTTONS
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border, size: 28), // Larger icon
                onPressed: () {
                  widget.wishlist.add(product);
                },
              ),
              IconButton(
                icon: const Icon(Icons.add_shopping_cart, size: 28), // Larger icon
                onPressed: () {
                  widget.cart.add(product);
                },
              ),
            ],
          ),
        ],
      ),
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