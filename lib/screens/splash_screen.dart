import 'package:flutter/material.dart';
import 'package:healthy/screens/home_page.dart';

import '../screens/login_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  static const routName = '/splash';

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3)).then((value) {
      Navigator.pushNamed(context, LoginPage.routName);
    });

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/image/splash.png',
            fit: BoxFit.cover,
            height: double.maxFinite,
          ),
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 42),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.pets_sharp, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      'Care4Pets',
                      style: TextStyle(
                        fontSize: 25,
                        color: Color(0xFFDEE1FE),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 73),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Helping you\n to keep',
                    style: TextStyle(
                      fontSize: 24,
                      color: Color(0xFFDEE1FE),
                      letterSpacing: 3.5 / 100,
                      height: 152 / 100,
                    ),
                    children: [
                      TextSpan(
                        text: ' your anabul',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(text: '\nstay healthy!'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
