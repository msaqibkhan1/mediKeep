import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';

import '../../core/constant/app_color.dart';

Widget tagBox({
  Color? bgColor,
  Color? titleColor,
  required String title,
  required BuildContext context,
  double? horizontalPadding,
  double? verticalPadding,
}) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: horizontalPadding ?? 10,
      vertical: verticalPadding ?? 0,
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: bgColor?.withOpacity(0.4) ?? AppColor.urgentTagColor,
    ),
    child: Text(title.toUpperCase(), style: AppTextSize.tagTextStyle(context)),
  );
}
