import 'package:flutter/material.dart';

class SquaredTile extends StatelessWidget {
  final String imagenPath;
  const SquaredTile({super.key, required this.imagenPath,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange),
        borderRadius: BorderRadius.circular(100),
        color: Colors.teal[200],
      ),
      child: Image.asset(imagenPath, height: 20.0),
    );
  }
}
