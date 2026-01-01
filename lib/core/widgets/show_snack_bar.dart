import 'package:flutter/material.dart';
import 'package:groceries_app/core/theming/colors_app.dart';

void showSnackBar(BuildContext context,
    {required String message, Color backgroundColor = ColorsApp.mainBlue}) {
  {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor,
        content: Text(message),
      ),
    );
  }
}
