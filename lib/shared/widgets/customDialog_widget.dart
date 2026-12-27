import 'package:flutter/material.dart';

import '../../core/constant/text_size.dart';
import 'customButton_widget.dart';

Future<dynamic> customDialog({
  required VoidCallback onTap,
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        titlePadding: EdgeInsets.only(top: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: EdgeInsets.all(8),
        actionsPadding: EdgeInsets.only(
          left: 12,
          right: 12,
          bottom: 12,
          top: 12,
        ),
        title: Center(
          child: Column(
            spacing: 10,
            children: [
              CircleAvatar(
                backgroundColor: Colors.red.withValues(alpha: 0.22),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Icon(Icons.warning_rounded, color: Colors.red),
                ),
              ),
              Text('Confirm Deletion?', style: AppTextSize.titleLarge(context)),
            ],
          ),
        ),
        content: Text(
          textAlign: TextAlign.center,
          'Are you sure you want to delete panadol \nfrom inventory?',
          style: AppTextSize.greyTextMedium(context),
        ),
        actions: [
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: customButton(
                  verticalPadding: 6,
                  buttonColor: Colors.grey,
                  title: 'Cancel',
                  onTap: () {
                    Navigator.pop(context);
                  },
                  context: context,
                ),
              ),
              Expanded(
                child: customButton(
                  verticalPadding: 6,
                  isOpacity: false,
                  buttonColor: Colors.red,
                  title: 'Delete',
                  onTap: onTap,
                  context: context,
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
