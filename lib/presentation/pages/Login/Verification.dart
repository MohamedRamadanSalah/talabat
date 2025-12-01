import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:talabat/core/constant/colors.dart';
import '../../widgets/Varificationedittext.dart';
import '../../widgets/customorangebutton.dart';

class VerificationPage extends StatefulWidget {
  @override
  State<VerificationPage> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationPage> {
  bool isChecked = false;
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();
  final TextEditingController controller3 = TextEditingController();
  final TextEditingController controller4 = TextEditingController();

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
                   Navigator.pushReplacementNamed(context,"ForgetPasswordScreen");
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

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Verification",
                style: TextStyle(
                  color: AppColors.White,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "We have sent a code to your email",
                style: TextStyle(color: Colors.grey),
              ),
              Text("example@gmail.com", style: TextStyle(color: Colors.white)),
            ],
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
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text("CODE", style: TextStyle(fontSize: 15)),
                            SizedBox(width: 160),
                            Text(
                              "Resend",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            Text(" in 50sec", style: TextStyle(fontSize: 16)),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Varificationedittext(controller: controller1),
                            SizedBox(width: 20),
                            Varificationedittext(controller: controller2),
                            SizedBox(width: 20),
                            Varificationedittext(controller: controller3),
                            SizedBox(width: 20),
                            Varificationedittext(controller: controller4),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            CustomButton(
                              text: 'Verify',
                              width: 310,
                              height: 60,
                              onPressed: () {},
                            ),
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
