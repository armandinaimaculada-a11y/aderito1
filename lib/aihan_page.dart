import 'package:flutter/material.dart';
import 'package:tib/komponente/my_google_bottom_bar.dart';

class AihanPage extends StatelessWidget{
  const AihanPage ({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body:GridView.count(
        crossAxisCount: 3,
        children: List.generate(15, (index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              child: Center(child: Image.asset('lib/images/uchiha.jpeg')),
            ),
          );
        }),
      ),
      bottomNavigationBar: ButtonNavbar(onTabChange: (index)=>(index)),
    );
  }
}