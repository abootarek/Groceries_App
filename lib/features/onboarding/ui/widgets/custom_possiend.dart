import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:groceries_app/core/helper/extension.dart';
import 'package:groceries_app/core/helper/spacing.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/styles_app.dart';
import 'package:groceries_app/core/widgets/button_custom_app.dart';

class CustomPositioned extends StatelessWidget {
  const CustomPositioned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 110.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/icon/icon_splash.png'),
          Text(
            '    Welcome \nto Groceries App',
            style: TextStyles.font25WhiteLetterSpacing,
          ),
          Text('Get your groceries in as fast as one hour',
              style: TextStyles.font16Gray),
          verticalSpace(20.h),
          AppTextButton(
            backgroundColor: ColorsApp.greenLight,
            buttonText: 'Get Started',
            buttonHeight: 50,
            buttonWidth: 320,
            onPressed: () {
              context.pushNamed(Routes.signInScreen);
            },
            textStyle: TextStyles.font17White,
          ),
        ],
      ),
    );
  }
}
