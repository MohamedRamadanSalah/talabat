import 'package:flutter/cupertino.dart';

import '../../widgets/customboarding.dart';

class Onboarding3Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      ImagePath: 'assets/images/Onboarding_03.png',
      Title: 'Order from choosen chef',
      Currentindex: 2,
      press: () {
        Navigator.pushReplacementNamed(context, "Onboardingpage4");
      },
    );
  }
}
