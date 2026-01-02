import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  final List<Product> cart;
  const CartScreen(this.cart, {super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Map<Product, int> quantity = {};

  @override
  void initState() {
    super.initState();
    for (var product in widget.cart) {
      quantity[product] = (quantity[product] ?? 0) + 1;
    }
  }

  double get totalPrice {
    double total = 0;
    quantity.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'boho.',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 56, 24, 12),
            fontSize: 26,
          ),
        ),
      ),
      body: quantity.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: quantity.keys.map((product) {
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          
                          leading: Image.asset(
                            product
                                .image, 
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(product.name), 
                          subtitle: Text(
                            'Rs ${product.price}',
                          ), 
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  setState(() {
                                    if (quantity[product]! > 1) {
                                      quantity[product] =
                                          quantity[product]! -
                                          1; // Decreases count
                                    } else {
                                      quantity.remove(product);
                                      widget.cart.remove(product);
                                    }
                                  });
                                },
                              ),
                              Text(
                                quantity[product].toString(),
                              ), // Shows current quantity
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    quantity[product] =
                                        quantity[product]! +
                                        1; // Increases count
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: Rs ${totalPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => const AlertDialog(
                              content: Text('Thank you for shopping 💖'),
                            ),
                          );
                        },
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
