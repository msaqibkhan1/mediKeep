import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/app_color.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

import '../../../../shared/widgets/customDialog_widget.dart';
import '../../../alert/presentation/view_model/upcomingMed_provider.dart';

class MedicineDetailScreen extends ConsumerWidget {
  final MedicineModel medicineModel;

  const MedicineDetailScreen({super.key, required this.medicineModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Medicine Details'),
        actions: [
          TextButton(
            onPressed: () {
              context.push('/addMedicine', extra: medicineModel);
            },
            child: Text('Edit', style: TextStyle(color: Colors.green)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 15,
            children: [
              customContainer(
                verticalPadding: 16,
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: tagColor('expired').withValues(alpha: 0.25),
                      ),
                      child: Icon(
                        Icons.medical_services,
                        color: tagColor('expired'),
                      ),
                    ),
                    Text(
                      '${medicineModel.name} ${medicineModel.strength}',
                      style: AppTextSize.headingSmall(context),
                    ),
                  ],
                ),
              ),

              // Expiry Date
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                  color: Colors.orange.withValues(alpha: 0.2),
                ),
                child: Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.watch_later),
                    Expanded(
                      child: Text(
                        'Expire ${medicineModel.expiryDate.toString().split(' ')[0]}',
                        style: AppTextSize.bodyBold(context),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: EdgeInsets.all(4),
                      child: Text(
                        '${daysLeftFunction(medicineModel)} Days Left',
                        style: AppTextSize.tagTextStyle(context),
                      ),
                    ),
                  ],
                ),
              ),
              customContainer(
                horizontalPadding: 16,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Form Factor',
                          style: AppTextSize.titleSmall(context),
                        ),
                        Text(
                          medicineModel.form,
                          style: AppTextSize.greyTextMedium(context),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Current Quantity',
                          style: AppTextSize.titleSmall(context),
                        ),
                        Text(
                          '${medicineModel.quantity} Units',
                          style: AppTextSize.greyTextMedium(context),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CreatedAt',
                          style: AppTextSize.titleSmall(context),
                        ),
                        Text(
                          medicineModel.createdAt.toString().split(' ')[0],
                          style: AppTextSize.greyTextMedium(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              medicineModel.notes != null
                  ? customContainer(
                      verticalPadding: 16,
                      child: Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notes',
                            style: AppTextSize.headingSmall(context),
                          ),
                          Text(
                            medicineModel.notes!,
                            style: AppTextSize.greyTextMedium(context),
                          ),
                        ],
                      ),
                    )
                  : Text(''),
              customButton(
                verticalPadding: 12,
                title: 'Remove Item',
                buttonColor: Colors.red,
                onTap: () async {
                  customDialog(
                    onTap: () async {
                      await ref
                          .read(medicineProvider.notifier)
                          .deleteMedicine(medicineModel.id!);
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    context: context,
                  );
                },
                context: context,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
