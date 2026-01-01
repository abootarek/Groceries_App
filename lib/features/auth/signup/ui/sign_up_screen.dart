import 'package:flutter/material.dart';
import 'package:groceries_app/core/helper/extension.dart';
import 'package:groceries_app/core/helper/spacing.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/widgets/button_custom_app.dart';
import 'package:groceries_app/features/auth/signup/ui/widgets/form_sign_up.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsApp.mistyGrey,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding, vertical: verticalPadding),
            child: Container(
              width: 580,
              height: 650,
              alignment: Alignment.center,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 3,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  FormSignUp(),
                  verticalSpace(30),
                  AppTextButton(
                    backgroundColor: ColorsApp.greenLight,
                    buttonText: 'Sign Up',
                    buttonHeight: buttonHeight,
                    buttonWidth: 580,
                    onPressed: () {
                      context.pushNamed(Routes.homeScreen);
                    },
                    textStyle: TextStyles.font17White,
                  ),
                  verticalSpace(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyles.font14Gray,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Sign In',
                          style: TextStyles.font14MainBlue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
