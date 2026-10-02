import 'package:flutter/material.dart';

class NotifsPage extends StatefulWidget {

  const NotifsPage(String s, {super.key, required this.title});

  final String title;

  @override
  State<NotifsPage> createState() => _NotifsPageState();
}


class _NotifsPageState extends State<NotifsPage> {
  
  // keeps the navigation bar persistent and allows switching between different pages based on the selected index.
  @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: const Text('Notifications'),
      ),
      body: Center(
        child: Icon(
          Icons.notifications,
          size: 150,
        )  
      ),
    );
  }
}