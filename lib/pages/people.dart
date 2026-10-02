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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Icon(
                Icons.lock,
                size: 150,
              ),
              Text(
                'Authorised People',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 30)
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
      )
    );
  }
}