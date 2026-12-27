import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';

import '../../../../core/constant/app_color.dart';

Widget customStateCard({
  Color? bgColor,
  Color? borderColor,
  Color? subtitleColor,
  Color? valueColor,
  required String title,
  required String value,
  required String subtitle,
  required BuildContext context,
}) {
  return Card(
    margin: EdgeInsets.all(4),
    color: bgColor ?? Colors.white,
    shape: RoundedRectangleBorder(
      side: BorderSide(
        color: borderColor ?? AppColor.secondaryColor,
        width: 0.3,
      ),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            title,
            style: AppTextSize.greyTextMedium(
              context,
            ).copyWith(color: subtitleColor ?? AppColor.lightTextColor1),
          ),
          Text(
            value,
            style: AppTextSize.headingMedium(
              context,
            ).copyWith(color: valueColor ?? AppColor.totalTextColor),
          ),
          Text(
            subtitle,
            style: AppTextSize.greyTextSmall(
              context,
            ).copyWith(color: subtitleColor ?? AppColor.lightTextColor1),
          ),
        ],
      ),
    ),
  );
}
