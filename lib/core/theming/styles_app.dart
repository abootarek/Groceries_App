import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:groceries_app/core/theming/colors_app.dart';
import 'package:groceries_app/core/theming/font_weight.dart';

const double horizontalPadding = 24.0;
const double verticalPadding = 55.0;
const double verticalSpaceAfterTitle = 96.0;
const double verticalSpaceAfterForm = 48.0;
const double buttonBorderRadius = 5.0;
const double buttonHeight = 56.0;

class TextStyles {
  static final TextStyle font11Black = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsApp.darkBlack,
  );
  static final TextStyle font14Gray = TextStyle(
    fontSize: 14.sp,
    color: ColorsApp.gray,
  );

  static final TextStyle font16Gray = TextStyle(
    fontSize: 16.sp,
    color: ColorsApp.gray,
  );
  static final TextStyle font17White = TextStyle(
    fontSize: 17.sp,
    color: ColorsApp.mistyGrey,
  );
  static final TextStyle font25WhiteLetterSpacing = TextStyle(
    fontSize: 25.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsApp.mistyGrey,
    letterSpacing: 2.0,
  );
  static final TextStyle font14Black = TextStyle(
    fontSize: 14.sp,
    color: ColorsApp.darkBlack,
  );
  static final TextStyle font18DarkBlack = TextStyle(
    fontSize: 18.sp,
    color: ColorsApp.darkBlack,
  );
  static final TextStyle font14MainBlue = TextStyle(
    fontSize: 14.sp,
    color: ColorsApp.greenLight,
  );
  static final TextStyle font16DarkBlackSemiBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsApp.darkBlack,
  );
  static final TextStyle font35White = TextStyle(
    fontSize: 35.sp,
    color: ColorsApp.whiteColor,
    fontWeight: FontWeightHelper.semiBold,
    letterSpacing: 1.0,
  );
}
