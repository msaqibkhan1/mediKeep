import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
import 'package:medikeep/features/community/data/services/blood_services.dart';
import 'package:medikeep/features/community/presentation/view_models/blood_provider.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

import '../../../../shared/widgets/customDialog_widget.dart';

class BloodPostDetailScreen extends ConsumerWidget {
  final BloodPostModel bloodPostModel;

  const BloodPostDetailScreen({super.key, required this.bloodPostModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Donor Information')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            customContainer(
              child: Column(
                spacing: 5,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.red.shade200,
                    radius: 25,
                    child: Text(
                      bloodPostModel.bloodGroup,
                      style: AppTextSize.headingSmall(context),
                    ),
                  ),
                  Text(
                    bloodPostModel.postType,
                    style: AppTextSize.titleLarge(context),
                  ),
                  Text(
                    'Name: ${bloodPostModel.name}',
                    style: AppTextSize.greyTextMedium(context),
                  ),
                  Text(
                    'Location: ${bloodPostModel.city}',
                    style: AppTextSize.greyTextMedium(context),
                  ),
                ],
              ),
            ),
            customContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Contact Number:',
                    style: AppTextSize.titleSmall(context),
                  ),
                  Text(
                    bloodPostModel.contactNumber,
                    style: AppTextSize.greyTextMedium(context),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF2F2),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: const Color(0xFFFFCACA)),
              ),
              child: Text(
                'Notice: MediKeep does not verify donor identity or medical eligibility.',
                style: TextStyle(fontSize: 11, color: Color(0xFFB42318)),
              ),
            ),
            SizedBox(height: 10),
            FirebaseAuth.instance.currentUser == null
                ? BloodServices().currentUser == bloodPostModel.id
                      ? customButton(
                          buttonColor: Colors.red,
                          title: 'Delete',
                          onTap: () {
                            customDialog(
                              onTap: () async {
                                await ref
                                    .read(bloodProvider.notifier)
                                    .deletePost(bloodPostModel.id);
                                if (!context.mounted) return;
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              context: context,
                            );
                          },
                          context: context,
                        )
                      : Text('')
                : Text(''),
          ],
        ),
      ),
    );
  }
}
