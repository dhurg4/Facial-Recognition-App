import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: Text('Notifications', 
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
                Icons.notifications,
                size: 150,
              ),
              Text(
                'Notifications',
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