import 'package:flutter/material.dart';
import 'package:groceries_app/core/routing/app_router.dart';
import 'package:groceries_app/screen_uitel_app.dart';

void main() {
  runApp(
    GroceriesApp(
      appRouter: AppRouter(),
    ),
  );
}
