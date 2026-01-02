import 'package:flutter/material.dart';
import 'home.dart';
import 'cart.dart';
import 'wishlist.dart';
import 'profile.dart';
import '../models/product.dart'; // Ensure this path is correct

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  
  int currentIndex = 0;
  List<Product> cart = [];
  List<Product> wishlist = [];

@override
  Widget build(BuildContext context) {
    
    Map<Product, int> itemQuantities = {};
    for (var item in cart) {
      itemQuantities[item] = (itemQuantities[item] ?? 0) + 1;
    }

   
    double totalAmount = 0;
    itemQuantities.forEach((product, qty) {
      totalAmount += product.price * qty;
    });

  
    final List<Widget> pages = [
      HomeScreen(cart: cart, wishlist: wishlist),
      WishlistScreen( wishlist),
      CartScreen( cart),
      ProfileScreen(
        totalAmount: totalAmount,
        totalItems: cart.length,
      ),
    ];
    return Scaffold(
      
      body: pages[currentIndex], 

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index; 
          });
        },
        
        // --- STYLING FIXES ---
        type: BottomNavigationBarType.fixed, // Prevents the "all white" shifting effect
        selectedItemColor: Colors.brown,     // Selected icon becomes Brown
        unselectedItemColor: Colors.grey,    // Unselected icons become Grey
        backgroundColor: Colors.white,       // Background of the bar
        
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}