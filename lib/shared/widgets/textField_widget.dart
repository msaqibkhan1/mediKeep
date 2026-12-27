import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

Widget customTextField({
  required String title,
  required String hintText,
  int? maxLines,
  required TextEditingController controller,
  bool isRequired = true,
  required BuildContext context,
  TextInputType? textInputType,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      Text(title, style: AppTextSize.titleSmall(context)),
      customContainer(
        verticalPadding: 0,
        child: TextFormField(
          keyboardType: textInputType,
          controller: controller,
          maxLines: maxLines ?? 1,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            border: InputBorder.none,
            hintText: hintText,
            hintStyle: AppTextSize.greyTextMedium(context),
          ),
          validator: (value) {
            if (isRequired && (value == null || value.trim().isEmpty)) {
              return '$title is required';
            }
            return null;
          },
        ),
      ),
    ],
  );
}
