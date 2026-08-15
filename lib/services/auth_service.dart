import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

ValueNotifier<AuthService> authService = ValueNotifier(AuthService()); //manages the authentication state of the user and notifies listeners when there are changes. It allows other parts of the application to react to changes in the authentication state.


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  User? get currentUser => _auth.currentUser;//current user

  Stream<User?> get authStateChanges => _auth.authStateChanges();//any changes in the authentication state of the user, such as signing in or signing out. It returns a stream of User objects.

  Future<User?> signIn({required String email, required String password}) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      print('Error signing in: $e');
      return null;
    }
  }

  Future<User?> createAccount({required String email, required String password}) async {
    try {
      bool isValidEmail = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);

      if (!isValidEmail) {
        throw Exception('Invalid email format');
      }

      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      print('Error signing up: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      print('Error sending password reset email: $e');
    }
  }

  Future<void> deleteAccount({required String email, required String password}) async {
    try {
      await currentUser?.reauthenticateWithCredential(EmailAuthProvider.credential(email: email, password: password));
      await _auth.currentUser?.delete();
      await signOut(); // Sign out the user after deleting the account
    } catch (e) {
      print('Error deleting account: $e');
    }
  }
}