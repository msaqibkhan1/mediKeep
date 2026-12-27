import 'package:flutter/material.dart';

import '../../core/constant/app_color.dart';

Widget customContainer({
  required Widget child,
  double? horizontalPadding,
  double? verticalPadding,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(
      horizontal: horizontalPadding ?? 10,
      vertical: verticalPadding ?? 8,
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColor.borderColor),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          blurRadius: 10,
          offset: Offset(0, 4),
          color: Colors.black.withValues(alpha: 0.03),
        ),
      ],
    ),
    child: child,
  );
}
