import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart'; // For Material widgets
import 'package:flutter/widget_previews.dart';
import 'package:fyp_app/services/auth_service.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:fyp_app/login.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:password_strength_indicator_plus/password_strength_indicator_plus.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';



class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.title});

  final String title;
  
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}



class _SignupScreenState extends State<SignupScreen> {
  //controllers to get ttext from the text fields
  final emailController = TextEditingController();
  final nameController = TextEditingController();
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

  //handling errors and exceptions during signup
  Future<void> _handleSignup() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final name = nameController.text.trim();

    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    bool isValidEmail = RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
    if (!isValidEmail) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      setState(() => _isLoading = false);
      return;
    }

    List<String> passwordErrors = await authService.passwordCheck(password);
    if (passwordErrors.isNotEmpty) {
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Password does not meet the requirements. Please try again.')),
        );

        setState(() => _isLoading = false);
        return;
      }
    }

    try {
      // Call the clean AuthService method
      await authService.createAccount(email: email, password: password, name: name);

      // Runs ONLY if account creation succeeds
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account created successfully!')),
        );
        setState(() => _isLoading = false);
        Navigator.of(context).pop(); // Return to Login Screen for users to log in with credentials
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
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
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
      backgroundColor: Color.fromARGB(255, 193, 230, 255),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Text(
                'Sign Up',
                style: GoogleFonts.raleway(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 70)
                ),
              const SizedBox(height: 50),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)), 
                    borderSide: BorderSide(color: Colors.blueGrey, width: 5)
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                style: GoogleFonts.raleway(color: Colors.black),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)), 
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
                  border: const OutlineInputBorder(borderRadius: 
                  BorderRadius.all(Radius.circular(10)), 
                  borderSide: BorderSide(color: Colors.blueGrey, width: 5)
                  ),
                  filled: true,
                  fillColor: Colors.white,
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
              const SizedBox(height: 20),
              //From: https://pub.dev/documentation/password_strength_indicator_plus/latest/
              PasswordStrengthIndicatorPlus(
                textController: passwordController,
                maxLength: 12,
                minLength: 6,
                successIcon: Iconsax.tick_circle,
                unSuccessIcon: Iconsax.close_circle,
                textSize: 16,
                hideRules: false,
              ),

              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _handleSignup,
                      child: Text('Sign Up', style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  // Navigate to the log in screen
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const LoginPage(title: 'Log in'),
                    ),
                  );
                },
                child:  Text('Already have an account? Log in',
                style: GoogleFonts.raleway(color: Colors.blueGrey, fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}