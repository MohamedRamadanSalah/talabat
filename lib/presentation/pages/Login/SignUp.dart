import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat/core/constant/colors.dart';
import 'package:talabat/data/models/UserModel.dart';
import 'package:talabat/presentation/cubits/AuthCubit/Auth_cubit.dart';
import '../../../core/utils/Validation.dart';
import '../../../core/utils/linknamewithemailcollection.dart';
import '../../widgets/LabledEditText.dart';
import '../../widgets/customorangebutton.dart';

class SignUppage extends StatefulWidget {
  @override
  State<SignUppage> createState() => _SignUPScreenState();
}

class _SignUPScreenState extends State<SignUppage> {
  bool isChecked = false;
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();
  final TextEditingController controller3 = TextEditingController();
  final TextEditingController controller4 = TextEditingController();
  var user = UserModel(uid: "0", email: "0");
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.Blackcolorapp,
      body: Column(
        children: [
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, "LoginScreen");
                  },
                  child: Image.asset(
                    "assets/icons/cackloginscreens.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sign Up",
                style: TextStyle(
                  color: AppColors.White,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          const Text(
            "Please sign up to get started",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 50),
          Expanded(
            child: Stack(
              children: [
                Image.asset(
                  "assets/images/WhiteBG.png",
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 5,
                  right: 5,
                  child: Form(
                    key: formkey,
                    child: Column(
                      children: [
                        LabeledEditText(
                          validateor: (value) =>
                              validateNotEmpty(value, "name"),
                          hint: 'Moahemd',
                          label: 'Name',
                          controller: controller1,
                          inputType: TextInputType.name,
                        ),

                        LabeledEditText(
                          validateor: (value) =>
                              validateNotEmpty(value, "email"),
                          hint: 'example@gmail.com',
                          label: 'EMAIL',
                          controller: controller2,
                          inputType: TextInputType.emailAddress,
                        ),
                        LabeledEditText(
                          validateor: (value) =>
                              validateNotEmpty(value, "password"),
                          hint: '************',
                          label: 'PASSWORD',
                          controller: controller3,
                          inputType: TextInputType.text,
                        ),
                        LabeledEditText(
                          validateor: (value) =>
                              validateNotEmpty(value, "password"),
                          hint: '************',
                          label: 'RE-TYPE PASSWORD',
                          controller: controller4,
                          inputType: TextInputType.text,
                        ),

                        SizedBox(height: 10),
                        BlocConsumer<LoginCubit, AuthStateState>(
                          listener: (context, state) {
                            if (state is FalierAuth) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error.message)),
                              );
                            } else if (state is AuthAuthenticated) {
                              user = state.user;
                              user.name = controller1.text;
                              // هنا بعد لما اليوزر اتسجل و اتعمله Auth
                              LinkNameEmail(user);

                              Navigator.pushReplacementNamed(
                                context,
                                "AccessLocation",
                              );
                            }
                          },
                          builder: (context, state) {
                            return CustomButton(
                              width: 327,
                              height: 62,
                              text: state is AuthLoading
                                  ? "Loadin..."
                                  : "Sign Up",
                              onPressed: () {
                                if (formkey.currentState!.validate() &&
                                    (controller3.text == controller4.text)) {
                                  context.read<LoginCubit>().SignUp(
                                    controller2.text,
                                    controller3.text,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("RE-TYPE correct PASSWORD"),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
