import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  const HomePage(String s, {super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {
  
  @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: const Text('Home'),
      ),
      body: Center(
        child: Icon(
          Icons.home,
          size: 150,
        ) 
      ),
    );
  }
}