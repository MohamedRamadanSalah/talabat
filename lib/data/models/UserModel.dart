class UserModel {
   String? uid;
   String? email;
   String ?name;
   String ?password;

  UserModel({this.uid, this.email,this.name , this.password});

  factory UserModel.FromMap(Map<String, dynamic> M) =>
      UserModel(uid: M["uid"] ?? "", email: M["email"] ?? "");

  Map<String, dynamic> ToMap(UserModel user) {
    return {"uid": user.uid, "email": user.email};
  }
}
