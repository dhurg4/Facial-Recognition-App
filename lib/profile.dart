import 'package:flutter/material.dart';
import 'package:fyp_app/login.dart';
import 'package:fyp_app/services/auth_service.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatefulWidget {

  const ProfilePage(String s, {super.key, required this.title});

  final String title;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}


class _ProfilePageState extends State<ProfilePage> {

  Future<void> _logout() async {
    await authService.value.signOut();
    if (mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage(title: 'Log in')), (route) => false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Logged out successfully!')),
      );
    }
    
  } 
 
    @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: Text('Profile', 
        style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)),
        backgroundColor: Colors.blueGrey[500],
      ),
      body: Center(
        child: Icon(
          Icons.person,
          size: 150,
        )
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {
          _logout();
        },
        child: const Text('Logout'),
      ),
    );
  }
}