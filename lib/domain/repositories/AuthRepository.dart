import 'dart:ui';

import 'package:talabat/data/models/UserModel.dart';

abstract class AuthRepsitory {
  Future<UserModel> SignIn(String email, String password);

  Future<UserModel> SignUp(String email, String Password);

  Future<void> SignOut();

}
