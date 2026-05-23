import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Get FirebaseAuth instance
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Check if user is logged in
  static bool isLoggedIn() {
    return _auth.currentUser != null;
  }

  // Get current user's email
  static String getUserEmail() {
    return _auth.currentUser?.email ?? 'No email found';
  }

  // Sign Up function
  static Future<String?> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // Success - no error message
    } on FirebaseAuthException catch (e) {
      // Handle specific Firebase errors
      if (e.code == 'weak-password') {
        return 'Password is too weak. Use at least 6 characters.';
      } else if (e.code == 'email-already-in-use') {
        return 'Email already exists. Try logging in.';
      } else {
        return e.message;
      }
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  // Login function
  static Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // Success - no error message
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No account found with this email.';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password. Please try again.';
      } else {
        return e.message;
      }
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  // Logout function
  static Future<void> logout() async {
    await _auth.signOut();
  }
}