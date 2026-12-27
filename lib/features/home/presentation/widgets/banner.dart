import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/constant/app_color.dart';
import '../../../../core/constant/text_size.dart';
import '../../../../shared/widgets/tag_box.dart';

Widget banner({
  required String title,
  required String subTitle,
  required VoidCallback onTap,
  required BuildContext context,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColor.alertBannerColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          tagBox(
            title: 'URGENT NOTICE',
            context: context,
            titleColor: AppColor.bannerTagTextColor,
          ),
          SizedBox(height: 15),
          Text(
            title,
            style: AppTextSize.headingSmall(
              context,
            ).copyWith(color: AppColor.bannerTitleColor),
          ),
          Text(
            subTitle,
            style: AppTextSize.greyTextMedium(
              context,
            ).copyWith(color: Colors.white70),
          ),
        ],
      ),
    ),
  );
}
