import 'package:flutter/material.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/widgets/button_custom_app.dart';
import 'package:groceries_app/core/widgets/text_form_field_app.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forget Password'),
        centerTitle: true,
        backgroundColor: ColorsApp.mistyGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: horizontalPadding, vertical: verticalPadding),
        child: Column(
          spacing: 20,
          children: [
            Center(
              child: Image.asset('assets/icon/image_icon.png'),
            ),
            Text(
              'Forget Password',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ColorsApp.darkBlack,
              ),
            ),
            Text(
              'Please enter your email address to receive a link to create a new password via email.',
              style: TextStyle(
                fontSize: 14,
                color: ColorsApp.gray,
              ),
              textAlign: TextAlign.center,
            ),
            AppTextFormField(
              maxLines: 1,
              textDirection: TextDirection.ltr,
              prefixIcon: Icon(Icons.email_outlined),
              keyboardType: TextInputType.emailAddress,
              hintText: 'Enter your email',
              labelText: 'Email',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                return null;
              },
            ),
            AppTextButton(
              buttonHeight: 55,
              backgroundColor: ColorsApp.greenLight,
              buttonText: 'Send',
              textStyle: TextStyles.font17White,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
