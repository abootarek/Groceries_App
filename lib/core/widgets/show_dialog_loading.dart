import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

// ToDo : import any necessary packages
Future<dynamic> showDialogLoading(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => Center(
      child: Lottie.asset(
        'assets/lottie/Loading_static.json' ?? 'Not Found',
        width: 200,
        height: 200,
      ),
    ),
  );
}
