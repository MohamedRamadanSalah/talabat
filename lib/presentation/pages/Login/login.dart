import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat/core/constant/colors.dart';
import 'package:talabat/core/utils/Validation.dart' show validateNotEmpty;
import 'package:talabat/data/models/UserModel.dart';
import 'package:talabat/presentation/cubits/AuthCubit/Auth_cubit.dart';
import '../../../core/utils/SharedPrefernceStorage.dart';
import '../../widgets/LabledEditText.dart';
import '../../widgets/customorangebutton.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isChecked = false;
  final TextEditingController controller = TextEditingController();
  final TextEditingController controller2 = TextEditingController();
  final formkey = GlobalKey<FormState>();
  UserModel? user22;
  UserModel? user11;

  void getdata() async {
    user11 = await RemebermeGetData();
    if (user11 != null) {
      controller.text = user11!.email!;
      controller2.text = user11!.password!;
      setState(() {});
    }
  }
  @override
  void initState() {
    super.initState();
    getdata(); // ⚡ مهم
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.Blackcolorapp,
      body: Column(
        children: [
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Log In",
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
            "Please sign in to your existing account",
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
                              validateNotEmpty(value, "email"),
                          hint: 'emailexample@gmail.com',
                          label: 'EMAIL',
                          controller: controller,
                          inputType: TextInputType.emailAddress,
                        ),

                        LabeledEditText(
                          hint: '************',
                          label: 'PASSWORD',
                          validateor: (value) =>
                              validateNotEmpty(value, "password"),
                          controller: controller2,
                          inputType: TextInputType.text,
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 7.0),
                          child: Row(
                            children: [
                              Checkbox(
                                value: isChecked,
                                onChanged: (bool? v) {
                                  setState(() {
                                    if (formkey.currentState!.validate()) {
                                      isChecked = v ?? true;
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Please Enter your data",
                                          ),
                                        ),
                                      );
                                    }
                                  });
                                },
                                fillColor: MaterialStateProperty.resolveWith((
                                  states,
                                ) {
                                  if (states.contains(MaterialState.selected)) {
                                    return AppColors.primaryColor;
                                  }
                                  return Colors.white;
                                }),
                              ),

                              Text(
                                "Remember me ",
                                style: TextStyle(
                                  color: Color(0xff7E8A97),
                                  fontSize: 13,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 70),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      "ForgetPasswordScreen",
                                    );
                                  },
                                  child: Text(
                                    "Forget Password",
                                    style: TextStyle(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        BlocConsumer<LoginCubit, AuthStateState>(
                          listener: (context, state) {
                            if (state is FalierAuth) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error?.message ?? "Error")),
                              );
                            } else if (state is AuthAuthenticated) {
                              user22 = state.user;
                              if (isChecked == true) {
                                user22?.email = controller.text;
                                user22?.password = controller2.text;
                              }
                              RemebermeSaveData(user22!);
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
                                  : "LogIN",
                              onPressed: () {
                                if (formkey.currentState!.validate()) {
                                  context.read<LoginCubit>().SignIn(
                                    controller.text,
                                    controller2.text,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please Enter your data"),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            SizedBox(width: 30),
                            Text(
                              "Don’t have an account?",
                              style: TextStyle(
                                fontSize: 20,
                                color: Color(0xff646982),
                              ),
                            ),
                            SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  "SignUPScreen",
                                );
                              },
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 17,
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 37),
                        Text("Or", style: TextStyle(fontSize: 19)),
                        SizedBox(height: 37),
                        Row(
                          children: [
                            SizedBox(width: 60),
                            Image.asset("assets/icons/facebookicon.png"),
                            SizedBox(width: 30),
                            Image.asset("assets/icons/twitericon.png"),
                            SizedBox(width: 30),
                            Image.asset("assets/icons/appleicon.png"),
                          ],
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
