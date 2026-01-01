import 'package:flutter/material.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/styles_app.dart';

class TopContentPage extends StatelessWidget {
  const TopContentPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      semanticContainer: true,
      clipBehavior: Clip.antiAlias,
      color: ColorsApp.mistyGrey,
      elevation: 1,
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: ColorsApp.greenLight),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            'Welcome Back! Mohamed ',
            style: TextStyles.font14Black,
          ),
          subtitle: Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: ColorsApp.darkBlack,
                size: 16,
              ),
              Text(
                'Cairo, Egypt',
                style: TextStyles.font18DarkBlack,
              ),
            ],
          ),
          trailing: CircleAvatar(
            radius: 24,
            backgroundColor: ColorsApp.backGroundWhite,
            child: Icon(
              Icons.person,
              color: ColorsApp.greenLight,
            ),
          ),
        ),
      ),
    );
  }
}
