import 'package:flutter/cupertino.dart';

import '../../widgets/customboarding.dart';

class Onboarding2Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      ImagePath: 'assets/images/Onboarding_02.png',
      Title: 'All your favorites',
      Currentindex: 1,
      press: () {
        Navigator.pushReplacementNamed(context, "Onboardingpage3");
      },
    );
  }
}
