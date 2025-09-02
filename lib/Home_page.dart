import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tib/shoping_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Sign out user method
  void signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: signUserOut,
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body:SingleChildScrollView(
       child : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // Gambar
            Image.asset('lib/images/uchiha-restaurant.jpg', height: 400),
            SizedBox(height: 20),

            // TULIS ORDER DI ALHA
          
            // Titulu order ai han
            SizedBox(height: 20),
            Text(
              'Order Ai - Han',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25.0,
                color: Colors.amber,
              ),
            ),

            // sub titulu ou deskrisaun, order aihan
            SizedBox(height: 10),
            Center(
             child: Text(
                'Ami Nia Loja Faan Ai - Han Mak hanesan,Ami Nia Loja Faan Ai - Han Mak hanesan,Ami Nia Loja Faan Ai - Han Mak hanesan',
                 style: TextStyle(color: Colors.blueGrey, fontSize: 16),
                 textAlign: TextAlign.center,
               ),
              ),
              SizedBox(height: 40),

            // Butaun
            Container(
            decoration: BoxDecoration(
              color: Colors.amber,
                borderRadius: BorderRadius.circular(8),
              ),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShopingPage()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      'Go Order',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,

                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
       ),
    ),
  );
}
}