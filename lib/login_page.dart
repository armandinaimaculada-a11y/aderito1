import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tib/komponente/my_butaun.dart';
import 'package:tib/komponente/my_textfiel.dart';
import 'package:tib/komponente/squared_tile.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  LoginPage({super.key});
  void signUserIn() async {

    //metode kona ba login ou sigIn
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
  
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //logo login ou imagen
                SizedBox(height: 10),
            
                Lottie.asset('lib/images/lottie/login1.json',height: 300, ),
            
                //testu deskripsaun bele komen tuir gostu
                Text(
                  'Materia Kontinuasaun UAS TI',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: Colors.orange.shade200,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                //komentario username textfiel
                SizedBox(height: 20),
                MyTextfield(
                  Controller: emailController,
                  hinText: 'Priense Email',
                  obscureText: false,
                ),
            
                //komentario username password
                SizedBox(height: 10),
                MyTextfield(
                  Controller: passwordController,
                  hinText: 'Priense Password',
                  obscureText: true,
                ),
                //haluan password
                const SizedBox(height: 8.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Colors.orange.shade200,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8.0),
                //komentario butaun login nian
                const SizedBox(height: 20.0),
                MyButton(text: 'Sign In', onTap: signUserIn),
            
                const SizedBox(height: 50.0),
                //lina kontinua login ,utiliza gmail,tiktok no facebbok,apple
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row( 
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.indigoAccent,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Ou Bele Kontinua Login',
                          style: TextStyle(
                            color: Colors.orange.shade200,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(thickness: 1.5, color: Colors.red)),
                    ],
                  ),
                ),
            
                //komentario laos member!registu iha ne'ee
                const SizedBox(height: 30.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SquaredTile(imagenPath: 'lib/images/icons8-google-48.png'),
                    SizedBox(width: 10),
                    SquaredTile(
                      imagenPath: 'lib/images/icons8-apple-logo-48.png',
                    ),
                    SizedBox(width: 10),
                    SquaredTile(
                      imagenPath: 'lib/images/icons8-tiktok-logo-48.png',
                    ),
                    SizedBox(width: 10),
                    SquaredTile(
                      imagenPath: 'lib/images/icons8-facebook-logo-48.png',
                    ),
                    SizedBox(width: 10),
                  ],
                ),
                //registu
                const SizedBox(height: 30.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'La Registu Membru?',
                      style: TextStyle(color: Colors.orange.shade200),
                    ),
                    const SizedBox(width: 10.0),
                    GestureDetector(
                      child: Text(
                        'Registu Agora',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}