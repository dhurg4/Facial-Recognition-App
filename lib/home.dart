import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: Text('Home', 
        style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)),
        backgroundColor: Colors.blueGrey[500],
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