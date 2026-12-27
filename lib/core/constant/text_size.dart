import 'package:flutter/material.dart';

import 'app_color.dart';

class ResponsiveText {
  static double textScale(double size, BuildContext context) {
    var shortestSide = MediaQuery.of(context).size.shortestSide;
    var textScale = shortestSide / 375;
    return (size * textScale).clamp(size * 0.09, size * 1.2);
  }
}

class AppTextSize {
  AppTextSize._();

  // headline
  static TextStyle headingLarge(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(28, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }
  static TextStyle headingMedium(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(22, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  static TextStyle headingSmall(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(18, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  //tag
  static TextStyle tagTextStyle(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(13, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  //Button TextStyle

  static TextStyle buttonTextLarge(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(15, context),
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );
  }

  static TextStyle buttonTextSmall(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(13, context),
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );
  }

  //Grey Text

  static TextStyle greyTextLarge(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(14, context),
      fontWeight: FontWeight.bold,
      color: AppColor.greyText,
    );
  }

  static TextStyle greyTextMedium(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(13, context),
      fontWeight: FontWeight.w600,
      color: AppColor.greyText,
    );
  }

  static TextStyle greyTextSmall(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(12, context),
      fontWeight: FontWeight.w600,
      color: AppColor.greyText,
    );
  }

  //Title

  static TextStyle titleLarge(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(15, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  static TextStyle titleSmall(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(14, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  // Body
  static TextStyle bodyBold(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(14, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }

  static TextStyle bodySmall(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveText.textScale(13, context),
      fontWeight: FontWeight.bold,
      color: AppColor.mainTextColor,
    );
  }
}
