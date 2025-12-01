import 'package:firebase_auth/firebase_auth.dart';

class AuthError {
  final String message;
  final int? code;
  AuthError(this.message, {this.code});
}


AuthError handleAuthFirebase(FirebaseAuthException e) {
  switch(e.code) {
    case "invalid-email":
      return AuthError("The email address is not valid");
    case "user-not-found":
      return AuthError("No user found with this email");
    case "wrong-password":
      return AuthError("Incorrect password");
    case "email-already-in-use":
      return AuthError("This email is already in use");
    case "weak-password":
      return AuthError("The password is too weak");
    case "network-request-failed":
      return AuthError("Please check your internet connection");
    default:
      return AuthError("An unknown error occurred");
  }
}
