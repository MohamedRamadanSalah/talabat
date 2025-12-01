import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:talabat/data/models/UserModel.dart';

void LinkNameEmail(UserModel user) async {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  await firestore.collection("user").doc(user.uid).set({
    "email": user.email,
    "name": user.name,
  });
}
