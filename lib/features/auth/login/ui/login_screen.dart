import 'package:flutter/material.dart';
import 'package:groceries_app/core/helper/extension.dart';
import 'package:groceries_app/core/helper/spacing.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/widgets/button_custom_app.dart';
import 'package:groceries_app/features/auth/login/ui/widgets/form_email_and_password.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Scaffold(
        backgroundColor: ColorsApp.mistyGrey,
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding, vertical: verticalPadding),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Container(
              width: 580,
              height: 550,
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
                  FormEmailAndPassword(),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(Routes.forgetPasswordScreen);
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Forgot Password?',
                        style: TextStyles.font14MainBlue,
                      ),
                    ),
                  ),
                  AppTextButton(
                    backgroundColor: ColorsApp.greenLight,
                    buttonText: 'Login',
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
                        'Don\'t have an account? ',
                        style: TextStyles.font14Gray,
                      ),
                      TextButton(
                        onPressed: () {
                          context.pushNamed(Routes.signUpScreen);
                        },
                        child: Text(
                          'Sign Up',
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
