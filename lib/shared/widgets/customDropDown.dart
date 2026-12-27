import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

Widget customDropDown({
  required String label,
  required String value,
  required List<String> listName,
  required Function(String?)? onChanged,
  required BuildContext context,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      Text(label, style: AppTextSize.titleSmall(context)),
      customContainer(
        verticalPadding: 7.5,
        child: DropdownButtonHideUnderline(
          child: DropdownButton(
            isDense: true,
            value: value,
            items: listName.map((String e) {
              return DropdownMenuItem(
                value: e,
                child: Text(e, style: AppTextSize.bodySmall(context)),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    ],
  );
}
