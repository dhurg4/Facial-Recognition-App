import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fyp_app/services/auth_service.dart';

class HomePage extends StatefulWidget {

  const HomePage(String s, {super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {

  User? user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final currentUser = await authService.value.getCurrentUser();
    if (!mounted) return;

    setState(() {
      user = currentUser;
    });
  }

  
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Icon(
                Icons.home,
                size: 150,
              ),
              Text(
                'Welcome, ${user?.displayName ?? 'User'}!',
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