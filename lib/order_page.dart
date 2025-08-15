import 'package:flutter/material.dart';
import 'package:tib/komponente/my_google_bottom_bar.dart'; // SESUAIKAN PATH

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Page'),
      ),
      body: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Image.asset('lib/images/assets/uchiha.jpeg', height: 200,width: 500,), // Ganti path sesuai lokasi file
    const SizedBox(height: 20),
    Text('WELCOME TO UCHIHA PLACE $_currentIndex'),
  ],
),
      bottomNavigationBar: ButtonNavbar(
        onTabChange: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}