import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../core/constant/colors.dart';
import '../../widgets/LabledEditText.dart';
import '../../widgets/customorangebutton.dart';

class ForgetPasswordpage extends StatefulWidget {
  @override
  State<ForgetPasswordpage> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordpage> {
  bool isChecked = false;
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.Blackcolorapp,
      body: Column(
        children: [
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context,"LoginScreen");
                  },
                  child: Image.asset(
                    "assets/icons/cackloginscreens.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Forgot Password",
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
                  child: Column(
                    children: [
                      LabeledEditText(
                        hint: 'emailexample@gmail.com',
                        label: 'EMAIL',
                        controller: controller,
                        inputType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 40),

                      CustomButton(
                        width: 300,
                        height: 60,
                        text: "Send COde",
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            "VerificationScreen",
                          );
                        },
                      ),
                    ],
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
