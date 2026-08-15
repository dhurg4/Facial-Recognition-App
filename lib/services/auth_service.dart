import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

ValueNotifier<AuthService> authService = ValueNotifier(AuthService()); //manages the authentication state of the user and notifies listeners when there are changes. It allows other parts of the application to react to changes in the authentication state.


//CLEAN AUTHENTICATION SERVICE DO EXCEPTION CATCHING IN MAIN
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  User? get currentUser => _auth.currentUser;//current user

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  get code => null;

  get message => null;//any changes in the authentication state of the user, such as signing in or signing out. It returns a stream of User objects.

  Future<User?> signIn({required String email, required String password}) async {
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }

  Future<User?> createAccount({required String email, required String password}) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    return userCredential.user;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> deleteAccount({required String email, required String password}) async {
    await currentUser?.reauthenticateWithCredential(EmailAuthProvider.credential(email: email, password: password));
    await _auth.currentUser?.delete();
    await signOut(); // Sign out the user after deleting the account
  }
}