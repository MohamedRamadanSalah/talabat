import 'package:flutter/cupertino.dart';

import '../../widgets/customboarding.dart';

class Onboarding4Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      ImagePath: 'assets/images/Onboarding_04.png',
      Title: 'Free delivery offers',
      Currentindex: 3,
      press: () {
        Navigator.pushReplacementNamed(context, "LoginScreen");
      },
    );
  }
}
