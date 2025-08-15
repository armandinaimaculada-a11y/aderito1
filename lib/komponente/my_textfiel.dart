import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final Controller;
  final String hinText;
  final bool obscureText;

  const MyTextfield({
    super.key,
    required this. Controller,
    required this.hinText,
    required this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        controller: Controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.amber),
          ),
          fillColor: Colors.white54,
          filled: true,
          hintText: hinText,
          hintStyle: TextStyle(color: Colors.white54),
        ),
      ),
    );
  }
}
