import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

ValueNotifier<AuthService> authService = ValueNotifier(AuthService()); //manages the authentication state of the user and notifies listeners when there are changes. It allows other parts of the application to react to changes in the authentication state.


//CLEAN AUTHENTICATION SERVICE DO EXCEPTION CATCHING IN MAIN
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  User? get currentUser => _auth.currentUser;//current user

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<User?> getCurrentUser() async {
    return currentUser;
  } 

  Future<bool> changeEmail({required String newEmail}) async {
    try {
      await currentUser?.verifyBeforeUpdateEmail(newEmail);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> changePassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      return false;
    }
  }


  Future<User?> signIn({required String email, required String password}) async {
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }

  Future<User?> signInWithGoogle() async {
    // Implement Google Sign-In logic here
    // This is a placeholder for the actual implementation
    throw UnimplementedError('Google Sign-In not implemented yet.');
  }

  Future<User?> createAccount({required String email, required String password, required String name}) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Update the user's profile with their name
    await userCredential.user?.updateProfile(displayName: name);

    return userCredential.user;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }



  Future<void> deleteAccount({required String email, required String password}) async {
    await currentUser?.reauthenticateWithCredential(EmailAuthProvider.credential(email: email, password: password));
    await _auth.currentUser?.delete();
    await signOut(); // Sign out the user after deleting the account
  }

  List<String> passwordCheck(String password) {
    List<String> errors = [];
    if (password.length < 6) {
      errors.add('Password must be at least 6 characters long.');
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      errors.add('Password must contain at least one uppercase letter.');
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      errors.add('Password must contain at least one lowercase letter.');
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      errors.add('Password must contain at least one number.');
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      errors.add('Password must contain at least one special character.');
    }
    return errors;
  }

}