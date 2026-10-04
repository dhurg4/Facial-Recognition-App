import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/login.dart';
import 'package:fyp_app/services/auth_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:password_strength_indicator_plus/password_strength_indicator_plus.dart';

class ResetPasswordPage extends StatefulWidget {
   const ResetPasswordPage({super.key, required this.title});

  final String title;

   @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
 }

 class _ResetPasswordPageState extends State<ResetPasswordPage> {
  User? user;
  final newPasswordController = TextEditingController();
  final emailController = TextEditingController();
  bool showPassword = false;
  bool isLoading = false;



  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  @override
  void dispose() {
    newPasswordController.dispose();
    super.dispose();
  }


  Future<void> _loadUser() async {
    final currentUser = await authService.value.getCurrentUser();
    if (!mounted) return;

    setState(() {
      user = currentUser;
    });
  }

  void resetPassword() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final success = await authService.value.changePassword(email: email);
      if (success) {
        isLoading = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email was sent if your email is registered. Please check your inbox.')), //firebase auth email enumeration prevents unregistered emails from being identified, so this message is generic
        );
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage(title: 'Log in')), (route) => false);
      } else {
        isLoading = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to reset password.')),
        );
      }
    } catch (e) {
      isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error resetting password: $e')),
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
                Icons.lock,
                size: 150,
              ),
              Text(
                'Reset Password',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 30)
              ),
              const SizedBox(height: 50),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Enter Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                style: GoogleFonts.raleway(color: Colors.black),
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: resetPassword,
                      child: Text('Reset Password', style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[500],
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Cancel', style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)), 
              ),
            ],
           ),
          ),
        ),
      ),
    );
  }



 }