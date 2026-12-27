import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';

import '../../core/constant/app_color.dart';

Widget customButton({
  required String title,
  required VoidCallback onTap,
  double? horizontalPadding,
  double? verticalPadding,
  required BuildContext context,
  Color? buttonColor,
  bool isOpacity = true,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(10),
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding ?? 12,
        vertical: verticalPadding ?? 12,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: buttonColor ?? AppColor.mainColor),
        borderRadius: BorderRadius.circular(10),
        color: isOpacity == false
            ? buttonColor ?? AppColor.mainColor
            : buttonColor?.withValues(alpha: 0.2) ?? AppColor.mainColor,
      ),
      child: Center(
        child: Text(
          title,
          style: AppTextSize.buttonTextSmall(context).copyWith(
            color: buttonColor == null
                ? Colors.white
                : isOpacity == false
                ? Colors.white
                : AppColor.mainColor,
          ),
        ),
      ),
    ),
  );
}
