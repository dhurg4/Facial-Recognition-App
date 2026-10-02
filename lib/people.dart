import 'package:flutter/material.dart';

class PeoplePage extends StatefulWidget {

  const PeoplePage(String s, {super.key, required this.title});

  final String title;

  @override
  State<PeoplePage> createState() => _PeoplePageState();
}


class _PeoplePageState extends State<PeoplePage> {
  
  @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: const Text('People'),
      ),
      body: Center(
        child: Icon(
          Icons.lock,
          size: 150,
        )  
      ),
    );
  }
}