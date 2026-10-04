import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/login.dart';
import 'package:fyp_app/services/auth_service.dart';
import 'package:google_fonts/google_fonts.dart';

class EmailResetPage extends StatefulWidget {
  const EmailResetPage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  State<EmailResetPage> createState() => _EmailResetPageState();
}

class _EmailResetPageState extends State<EmailResetPage> {
  User? user;
  final emailController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> _loadUser() async {
    final currentUser = await authService.value.getCurrentUser();
    if (!mounted) return;

    setState(() {
      user = currentUser;
    });
  }

  void resetEmail() async {
    final newEmail = emailController.text.trim();

    if (newEmail.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a new email')),
      );
      return;
    }

    setState(() => isLoading = true);

    
    bool isValidEmail = RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(newEmail);
    if (!isValidEmail) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      setState(() => isLoading = false);
      return;
    }

    if (newEmail == user?.email) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('New email cannot be the same as the current email')),
      );
      isLoading = false;
      return;
    }

    try {
      final success = await authService.value.changeEmail(newEmail: newEmail);
      if (success) {
        isLoading = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email reset confirmation was sent to your new email address. Please check your inbox.')),
        );
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage(title: 'Log in')), (route) => false);
      } else {
        isLoading = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to reset email.')),
        );
      }
    } on FirebaseAuthException catch (e) { // depending on the error we give specific messages
      String errorMessage = 'An error occurred during sign up.';

      if (e.code == 'email-already-in-use') {
        errorMessage = 'This email is already registered. Please log in instead.';
      } else if (e.code == 'invalid-password') {
        errorMessage = 'The password provided is too weak.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'The email address is invalid.';
      } else if (e.message != null) {
        errorMessage = e.message!;
      }

      if (mounted) {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, //removes back button from app bar
        title: Text('Reset Email', 
        style: GoogleFonts.raleway(color: Colors.white, fontSize: 20)),
        backgroundColor: Colors.blueGrey[500],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.email,
                size: 150,
              ),
              Text(
                'Reset Email',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 30)
              ),
              const SizedBox(height: 50),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Enter New Email',
                  border: OutlineInputBorder(),
                ),
                style: GoogleFonts.raleway(color: Colors.black),
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: resetEmail,
                      child: Text('Reset Email', style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 20, fontWeight: FontWeight.bold)),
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
    );

  }
}