import 'package:flutter/material.dart';
import 'package:healthy/screens/login_page.dart';

import 'package:healthy/screens/splash_screen.dart';
import './screens/home_page.dart';
import './screens/profile_page.dart';
import 'screens/grooming_page.dart';
import 'screens/chats/chat_page.dart';
import './screens/chats/chatting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      routes: {
        SplashScreen.routName: (context) => SplashScreen(),
        LoginPage.routName: (context) => LoginPage(),
        HomePage.routName: (context) => HomePage(),
        ProfilePage.routName: (context) => ProfilePage(),
        GroomingPage.routName: (context) => GroomingPage(),
        ChatPage.routName: (context) => ChatPage(),
        Chatting.routName: (context) => Chatting(),
        ProfilePage.routName: (context) => ProfilePage(),
      },
    );
  }
}
