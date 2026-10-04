import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart'; // For Material widgets
import 'package:flutter/widget_previews.dart';
import 'package:fyp_app/services/auth_service.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:fyp_app/firstpage.dart';
import 'package:fyp_app/signup.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fyp_app/pages/resets/passreset.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool showPassword = false; // Initialize the showPassword flag
  bool _isLoading = false;



  final authService = AuthService(); // Instance of AuthService to handle authentication


  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  //handling errors and exceptions during login
  Future<void> _handleLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
        // Call the clean AuthService method
        await authService.signIn(email: email, password: password);

        // Runs ONLY if login succeeds
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login successful!')),
          );

          // Code from https://docs.flutter.dev/cookbook/navigation/navigation-basics
          // Navigate to the home screen after successful login
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const FirstPage(title: 'Facial Recognition Demo Home Page'),
            ),
          );
          setState(() => _isLoading = false);
        }
      } on FirebaseAuthException catch (e) { // depending on the error we give specific messages
        String errorMessage = 'An error occurred during login.';

        //From https://stackoverflow.com/questions/66633263/how-to-check-if-email-exists-in-firebase-auth by Harsh Chovatiya

        if (e.code == 'invalid-password') {
          errorMessage = 'Invalid password.';
        }else if (e.code == 'invalid-credential') {
          errorMessage = 'The provided credential is invalid.';
        } else if (e.code == 'user-disabled') {
          errorMessage = 'This user account has been disabled.';
        } else if (e.code == 'user-not-found') {
          errorMessage = 'No user found with this email.';
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMessage),
              backgroundColor: Colors.red,
            ),
          );
          setState(() => _isLoading = false);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
          setState(() => _isLoading = false);
        }
      }
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 193, 230, 255),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Text(
                'Login',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 70)
              ),
              const SizedBox(height: 50),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(
                    Radius.circular(10)), 
                    borderSide: BorderSide(color: Colors.blueGrey, width: 5)
                    ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                style: GoogleFonts.raleway(color: Colors.black),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), 
                  borderSide: BorderSide(color: Colors.blueGrey, width: 5)
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  // From: https://www.geeksforgeeks.org/flutter/flutter-show-hide-password-in-textfield/
                  suffixIcon: IconButton(
                     icon: Icon(showPassword
                         ? Icons.visibility
                         : Icons.visibility_off),
                     onPressed: () {
                       setState(
                         () {
                           showPassword = !showPassword;
                         },
                       );
                     },
                   ),
                ),
                style: GoogleFonts.raleway(color: Colors.black),
              ),
              const SizedBox(height: 5),
              TextButton(
                onPressed: () {
                  // Navigate to the Reset Password screen
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const ResetPasswordPage(title: 'Reset Password'),
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove default padding
                  alignment: Alignment.centerLeft, // Align text to the left
                ),
                child: Text('Forgot your password? Reset it', style: GoogleFonts.raleway(color: Colors.redAccent, fontSize: 15, fontWeight: FontWeight.normal)),
              ),
              const SizedBox(height: 20),

              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _handleLogin,
                      child: Text('Login', style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 15, fontWeight: FontWeight.bold)),
                    ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  // Navigate to the sign-up screen
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const SignupScreen(title: 'Sign Up'),
                    ),
                  );
                },
                child: Text('Don\'t have an account? Sign up', style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 15, fontWeight: FontWeight.bold)),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}