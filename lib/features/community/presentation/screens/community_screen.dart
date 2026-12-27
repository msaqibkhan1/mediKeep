import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/utils/app_toast.dart';
import 'package:medikeep/core/utils/typing_text.dart';
import 'package:medikeep/features/auth/presentation/view_model/auth_provider.dart';
import 'package:medikeep/features/community/data/services/blood_services.dart';
import 'package:medikeep/features/community/presentation/view_models/blood_provider.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

class CommunityScreen extends ConsumerWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.height;
    String isDocAvailable = 'Saqib';
    final bloodPro = ref.watch(bloodProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Blood Donor Network'),
        actionsPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        actions: [
          customButton(
            title: '+ Post Request',
            onTap: () {
              if (FirebaseAuth.instance.currentUser == null) {
                context.push('/authScreen');
              } else if (BloodServices().currentUser == isDocAvailable) {
                AppToast.showToast(
                  'You have already posted. Delete your previous post to create a new one.',
                );
              } else {
                context.push('/postScreen');
              }
            },
            buttonColor: Colors.green,
            horizontalPadding: 5,
            verticalPadding: 6,
            context: context,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            bloodPro.when(
              data: (data) {
                if (data.isEmpty) {
                  return Expanded(
                    child: Center(
                      child: TypingText(text: 'No Blood Posts Yet 🩸'),
                    ),
                  );
                }
                return Expanded(
                  child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final bloodData = data[index];
                      isDocAvailable = bloodData.id;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: InkWell(
                          onTap: () {
                            context.push('/bloodDetail', extra: bloodData);
                          },
                          child: customContainer(
                            child: Row(
                              spacing: 15,
                              children: [
                                Container(
                                  height: height * 0.05,
                                  width: width * 0.05,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.red.withValues(alpha: 0.4),
                                  ),
                                  child: Center(
                                    child: Text(
                                      bloodData.bloodGroup,
                                      style: AppTextSize.headingSmall(context),
                                    ),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      bloodData.name,
                                      style: AppTextSize.titleLarge(context),
                                    ),
                                    Text(
                                      'City : ${bloodData.city}',
                                      style: AppTextSize.greyTextMedium(
                                        context,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
              error: (err, stack) => Text('Error $err'),
              loading: () => Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
