import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class ButtonNavbar extends StatelessWidget {
  final void Function(int) onTabChange;

  const ButtonNavbar({Key? key, required this.onTabChange}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GNav(
        activeColor: Colors.green.shade300,
        color: Colors.white,
        backgroundColor: Colors.green.shade400,
        padding: const EdgeInsets.all(16),
        mainAxisAlignment: MainAxisAlignment.center,
        onTabChange: onTabChange,
        tabs: const [
          GButton(icon: (Icons.home), text: 'Shopping'),
          GButton(icon: (Icons.shopping_cart), text: 'Cart'),
          GButton(icon: (Icons.person), text: 'Profile'),
        ],
      ),
    );
  }
}