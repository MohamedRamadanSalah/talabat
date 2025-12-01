import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'customorangebutton.dart';

class OnboardingWidget extends StatefulWidget {
  final String ImagePath;
  final String Title;
  final int Currentindex;
  final VoidCallback press;

  const OnboardingWidget({
    super.key,
    required this.ImagePath,
    required this.Title,
    required this.Currentindex,
    required this.press,
  });

  @override
  State<OnboardingWidget> createState() => _OnboardingWidgetState();
}

class _OnboardingWidgetState extends State<OnboardingWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Column(
        children: [
          SizedBox(height: 70),
          Padding(
            padding: const EdgeInsets.only(left: 67, right: 68),
            child: Image.asset(widget.ImagePath, width: 240, height: 292),
          ),
          SizedBox(height: 40),
          Text(
            widget.Title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),
          Text(
            "Get all your loved foods in one once place,\n   you just place the orer we do the rest",
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 16,
              color: Color(0xff646982),
            ),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              bool isActive = index == widget.Currentindex;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Image.asset(
                  isActive
                      ? "assets/icons/noremptycir.png"
                      : "assets/icons/emptycir.png",
                  width: 14,
                  height: 14,
                ),
              );
            }),
          ),
          SizedBox(height: 20),

          CustomButton(
            text: 'Next',
            width: 327,
            height: 62,
            onPressed: widget.press,
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: (){Navigator.pushReplacementNamed(context, "LoginScreen");},
              child: Text("Skip", style: TextStyle(color: Color(0xff646982))),
            ),
          ),
        ],
      ),
    );
  }
}
