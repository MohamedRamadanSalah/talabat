import 'package:flutter/cupertino.dart';

import '../../widgets/customboarding.dart';

class Onboarding1Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      ImagePath: 'assets/images/Onboarding_01.png',
      Title: 'All your favorites',
      Currentindex: 0,
      press: () {
        Navigator.pushReplacementNamed(context, "Onboardingpage2");
      },
    );
  }
}
