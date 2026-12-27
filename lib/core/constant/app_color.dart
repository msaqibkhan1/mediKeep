import 'dart:ui';

import 'package:flutter/material.dart';

class AppColor {
  static Color mainColor = Color(0xff142b4a);

  static Color alertBannerColor = Color(0xff142b4a);
  static Color upComingBoxColor = Color(0xfff6f6f2);
  static Color expireBoxColor = Color(0xfff6f3f4);

  // tag
  static Color urgentTagColor = Color(0xfff4b942);

  // text
  static Color expireTextColor = Color(0xffe76f6a);
  static Color upcomingTextColor = Color(0xfff4b942);
  static Color totalTextColor = Color(0xff142b4a);

  //light text color
  static Color lightTextColor1 = Color(0xff35bbcf);
  static Color lightTextColor2 = Color(0xff9e272d);
  static Color lightTextColor3 = Color(0xff35bbcf);

  //main Text Color
  static Color mainTextColor = Color(0xff142b4a);
  static Color secondaryColor = Color(0xff16a6a1);
  //static const Color primaryColor = Color(0xFF0E9F99);

  //Banner Color
  static Color bannerColor = Color(0xff142b4a);
  static Color bannerTitleColor = Colors.white;
  static Color bannerSubtitleColor = Colors.white70;
  static Color bannerTagTextColor = Color(0xff142b4a);

  // grey Text
  static Color greyText = Color(0xff667085);

  //Box Border Color
  // static Color borderColor = Colors.black12;
  static Color borderColor = Color(0xFFE2E8F0);
}

// Tag Colors

Color tagColor(String tagValue) {
  final colors = {
    'upcoming': AppColor.upcomingTextColor,
    'expired': AppColor.expireTextColor,
    'good': AppColor.secondaryColor,
  };
  return colors[tagValue] ?? AppColor.mainTextColor;
}
