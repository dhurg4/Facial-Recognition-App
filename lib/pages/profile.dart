import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/login.dart';
import 'package:fyp_app/services/auth_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fyp_app/pages/resets/passreset.dart';
import 'package:fyp_app/pages/resets/emailreset.dart';

class ProfilePage extends StatefulWidget {

  const ProfilePage(String s, {super.key, required this.title});

  final String title;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}


class _ProfilePageState extends State<ProfilePage> {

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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Icon(
                Icons.person,
                size: 150,
              ),
              Text(
                'Hello, ${user?.displayName ?? 'User'}!',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 30)
              ),
              const SizedBox(height: 50),
              Text(
                'Email: ${user?.email ?? 'Not available'}',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontSize: 20)
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Navigate to the Reset Email page
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EmailResetPage(title: 'Reset Email')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[500],
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Reset Email', style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)), 
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Navigate to the Reset Password page
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ResetPasswordPage(title: 'Reset Password')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[500],
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Reset Password', style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)), 
              ),
              
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: _logout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[300],
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Logout', style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    )
   );
  }
}