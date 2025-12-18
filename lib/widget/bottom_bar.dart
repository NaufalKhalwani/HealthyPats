import 'package:flutter/material.dart';
import 'package:healthy/screens/chats/chat_page.dart';
import 'package:healthy/screens/grooming_page.dart';
import 'package:healthy/screens/home_page.dart';
import '../screens/profile_page.dart';

class BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        color: Colors.lightBlue[50],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, HomePage.routName);
            },
            icon: Icon(Icons.home_outlined, size: 30),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, GroomingPage.routName);
            },
            icon: Icon(Icons.pets, color: Colors.lightBlue, size: 25),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, ChatPage.routName);
            },
            icon: Icon(Icons.chat_bubble_outline_rounded, size: 25),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, ProfilePage.routName);
            },
            icon: Icon(Icons.person_outline_outlined, size: 30),
          ),
        ],
      ),
    );
  }
}
