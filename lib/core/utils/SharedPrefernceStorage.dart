import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talabat/data/models/UserModel.dart';
// lib/core/utils/SharedPrefernceStorage.dart
Future<void>RemebermeSaveData(UserModel user)async{
  SharedPreferences share = await SharedPreferences.getInstance();

  // نستخدم فحص شرطي آمن
  if (user.email != null && user.password != null) {
    await share.setString("email", user.email!);
    await share.setString("password", user.password!);
  }
  // لو أحد القيمتين null، لن يتم الحفظ، ولن يحدث Crash
}
Future<UserModel?> RemebermeGetData() async {
  SharedPreferences share = await SharedPreferences.getInstance();
  String? email = share.getString("email");
  String? password = share.getString("password");

  if(email == null || password == null) return null;

  UserModel user = UserModel();
  user.email = email;
  user.password = password;
  return user; // ⚡ ترجع user الصحيح
}
