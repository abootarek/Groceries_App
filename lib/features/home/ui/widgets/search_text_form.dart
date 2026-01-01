
import 'package:flutter/material.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/widgets/text_form_field_app.dart';

class SearchTextForm extends StatelessWidget {
  const SearchTextForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: ColorsApp.greenLight,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      maxLines: 1,
      textDirection: TextDirection.ltr,
      prefixIcon: Icon(Icons.search),
      keyboardType: TextInputType.text,
      hintText: 'Search groceries',
      labelText: 'Search',
      validator: (value) {
        return null;
      },
    );
  }
}
