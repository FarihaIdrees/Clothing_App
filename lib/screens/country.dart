import 'package:flutter/material.dart';
import 'main_nav.dart';

class CountryScreen extends StatelessWidget {
  const CountryScreen({super.key});

  Widget regionTile(String name, String currency) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(name),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(currency, style: const TextStyle(color: Colors.grey)),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 188, 128, 106),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Select your Region",
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),
            const SizedBox(height: 30),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainNavScreen()),
                );
              },
              child: Column(
                children: [regionTile("Pakistan", "PKR"),
              regionTile("United Kingdom", "£"),
            regionTile("United Arab Emirates", "AED"),
            regionTile("United States", "USD"),
                ],
              ),
              
            ),
           
          ],
        ),
      ),
    );
  }
}