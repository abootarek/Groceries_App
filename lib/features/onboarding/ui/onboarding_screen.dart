import 'package:flutter/material.dart';
import 'package:groceries_app/features/onboarding/ui/widgets/custom_possiend.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Image.asset(
                'assets/image/onbording.png',
                fit: BoxFit.cover,
              ),
            ),
            CustomPositioned(),
          ],
        ),
      ),
    );
  }
}
