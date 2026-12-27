import 'package:flutter/material.dart';

import '../../../../core/constant/app_color.dart';
import '../../../../core/constant/text_size.dart';
import '../../../../shared/widgets/tag_box.dart';

Widget medicineBox({
  required String title,
  required String quantity,
  required String expiryDate,
  required String tagValue,
  required VoidCallback onTap,
  required BuildContext context,
}) {
  return Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 15,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: tagColor(tagValue.toLowerCase()).withOpacity(0.2),
              ),
              child: Icon(
                Icons.medical_services,
                color: tagColor(tagValue.toLowerCase()),
              ),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: AppTextSize.titleSmall(context),
                  ),
                  Text(quantity, style: AppTextSize.greyTextMedium(context)),
                  Text(expiryDate, style: AppTextSize.greyTextMedium(context)),
                ],
              ),
            ),
            tagBox(
              title: tagValue,
              bgColor: tagColor(tagValue.toLowerCase()),
              context: context,
            ),
          ],
        ),
      ),
    ),
  );
}
