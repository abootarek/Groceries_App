import 'package:flutter/material.dart';
import 'package:groceries_app/core/helper/spacing.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/widgets/text_form_field_app.dart';

class FormSignUp extends StatefulWidget {
  const FormSignUp({
    super.key,
  });

  @override
  State<FormSignUp> createState() => _FormSignUpState();
}

class _FormSignUpState extends State<FormSignUp> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset('assets/icon/image_icon.png'),
          ),
          verticalSpace(20),
          Text(
            'Create Account',
            style: TextStyles.font18DarkBlack,
          ),
          AppTextFormField(
            maxLines: 1,
            controller: _usernameController,
            textDirection: TextDirection.ltr,
            prefixIcon: Icon(Icons.person_outline),
            keyboardType: TextInputType.emailAddress,
            hintText: 'Enter your Username',
            labelText: 'Username',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your username';
              }
              return null;
            },
          ),
          AppTextFormField(
            maxLines: 1,
            controller: _emailController,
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
          AppTextFormField(
            maxLines: 1,
            isObscureText: _isObscure,
            controller: _passwordController,
            textDirection: TextDirection.ltr,
            prefixIcon: Icon(Icons.lock_outline),
            keyboardType: TextInputType.emailAddress,
            hintText: 'Enter your password',
            labelText: 'Password',
            suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
                icon: Icon(Icons.visibility)),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
