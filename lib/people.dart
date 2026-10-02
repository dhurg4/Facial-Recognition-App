import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: Text('People',
        style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)),
        backgroundColor: Colors.blueGrey[500],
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