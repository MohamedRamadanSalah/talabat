import 'package:firebase_auth/firebase_auth.dart';

import '../../models/UserModel.dart';

class FirebaseAuthdatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserModel> SignIn(String email, String Password) async {
    final UCredintial = await _auth.signInWithEmailAndPassword(
      email: email,
      password: Password,
    );
    final u = UCredintial.user;
    return UserModel(uid: u!.uid, email: u.email ?? "");
  }

  Future<void> SignOut() async => await _auth.signOut();

  Future<UserModel> SignUP(String email, String password) async {
    final UCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final U = UCredential.user;
    return UserModel(uid: U!.uid, email: U.email ?? "");
  }

  Future<void> sendOtpToEmail(String email) async {
    // check if user exists
    final methods = await _auth.fetchSignInMethodsForEmail(email);
    if (methods.isEmpty) throw "Email not found";
  }
}