import 'package:flutter/material.dart';
import 'package:tib/modul/aihan.dart';
import 'package:tib/modul/kard.dart';
import 'package:tib/komponente/aihan_title.dart';
import 'package:provider/provider.dart';
import 'package:tib/komponente/my_google_bottom_bar.dart'; 

class ShopingPage extends StatefulWidget {
  const ShopingPage({super.key});

  @override
  State<ShopingPage> createState() => _ShopingPageState();
}

class _ShopingPageState extends State<ShopingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12.00),
            margin: EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.lightGreenAccent[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Buka Iha nee'),
                Icon(Icons.search),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: Text('koko layout shopping auto file'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hot Pics',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    )),
                Text('See All',
                    style: TextStyle(color: Colors.lightBlueAccent)),
              ],
            ),
          ),
          Expanded(
            child: Consumer<Kard>(
              builder: (context, kard, child) {
                return ListView.builder(
                  itemCount: kard.getAihanList().length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    Aihan aihan = kard.getAihanList()[index];
                    return AihanTitle(aihan: aihan);
                  },
                );
              },
            ),
          )
        ],
      ),
      bottomNavigationBar: ButtonNavbar(
        onTabChange: (index) {
          print('Tab berubah ke index: $index');
        },
      ),
    );
  }
}