import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistScreen extends StatelessWidget {
  final List<Product> wishlist;
  const WishlistScreen(this.wishlist, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('boho.',style: TextStyle(fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 56, 24, 12),fontSize: 26,),)),
      body: ListView.builder(
        itemCount: wishlist.length,
        itemBuilder: (context, index) {
          return ListTile(
  // 1. Add the Image on the left
  leading: Image.asset(
    wishlist[index].image, 
    width: 50, 
    fit: BoxFit.cover,
  ),
  // 2. The Product Name
  title: Text(wishlist[index].name),
  // 3. Add the Price underneath
  subtitle: Text('Rs ${wishlist[index].price}'),
  // 4. Optional: Add a trailing delete icon
  trailing: const Icon(Icons.favorite, color: Colors.red),
);
          // return ListTile(
          //   title: Text(wishlist[index].name),
          // );
        },
      ),
    );
  }
}