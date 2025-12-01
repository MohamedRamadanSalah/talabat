import 'package:firebase_core/firebase_core.dart';
import 'package:talabat/data/models/UserModel.dart';
import 'package:talabat/domain/repositories/AuthRepository.dart';

import '../datasources/remote/FirebaseAuthdatasource.dart';

class FirebaseAuthRepository implements AuthRepsitory {
  final FirebaseAuthdatasource remote;

  FirebaseAuthRepository(this.remote);

  @override
  Future<UserModel> SignIn(String email, String password) {
    return remote.SignIn(email, password);
  }

  @override
  Future<void> SignOut() {
    return remote.SignOut();
  }

  @override
  Future<UserModel> SignUp(String email, String Password) {
    return remote.SignUP(email, Password);
  }

}
