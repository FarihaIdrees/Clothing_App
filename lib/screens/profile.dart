import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final double totalAmount; 
  final int totalItems;    

  const ProfileScreen({
    super.key, 
    required this.totalAmount, 
    required this.totalItems
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          'assets/logo.jpg', 
         height: 200,
          errorBuilder: (context, error, stackTrace) {
        return const Text('boho.', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold));
        },
         ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'WELCOME FARIHA',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037), 
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("ORDER SUMMARY", 
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12)),
                  const Divider(height: 30),
                  _summaryRow("Total Purchased Items", totalItems.toString().padLeft(2, '0')),
                  const SizedBox(height: 12),
                  _summaryRow("Total Spent", "Rs. ${totalAmount.toInt()}"),
                ],
              ),
            ),

            const SizedBox(height: 30),
            const Text("ACCOUNT DETAILS", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _infoTile("EMAIL ADDRESS", "fariha@gmail.com"),

            const SizedBox(height: 30),
            const Text("PAYMENT METHOD", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _paymentCard(),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 15)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
      ],
    );
  }

  Widget _infoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 15)),
        const Divider(),
      ],
    );
  }

  Widget _paymentCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.credit_card, color: Color(0xFF5D4037)),
        title: const Text("Visa / Debit Card", style: TextStyle(fontSize: 14)),
        subtitle: const Text("** ** ** 4490"),
        trailing: const Text("EDIT", style: TextStyle(color: Color(0xFF5D4037), fontWeight: FontWeight.bold)),
      ),
    );
  }
}