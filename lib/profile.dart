import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/login.dart';
import 'package:fyp_app/services/auth_service.dart';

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
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: const Text('Profile'),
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