import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/features/alert/presentation/view_model/upcomingMed_provider.dart';
import 'package:medikeep/features/alert/presentation/view_model/utility_provider.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';
import 'package:medikeep/shared/widgets/tag_box.dart';

import '../view_model/expireMed_provider.dart';

class AlertScreen extends ConsumerWidget {
  const AlertScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expireMedProvider = ref.watch(expiredMedicineProvider);
    final upcomingMedProvider = ref.watch(upcomingMedicineProvider);
    final isExpired = ref.watch(isExpiredTab);
    return Scaffold(
      appBar: AppBar(title: Text('Expiry Alerts')),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 14),
        child: Column(
          spacing: 5,
          children: [
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Color(0xffedf2f6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                spacing: 5,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        ref.read(isExpiredTab.notifier).state = false;
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: isExpired ? Colors.transparent : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Upcoming(${upcomingMedProvider.length})',
                            style: AppTextSize.bodyBold(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        ref.read(isExpiredTab.notifier).state = true;
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: isExpired ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Expired(${expireMedProvider.length})',
                            style: AppTextSize.bodyBold(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: isExpired
                    ? expireMedProvider.length
                    : upcomingMedProvider.length,
                itemBuilder: (context, index) {
                  final data = isExpired
                      ? expireMedProvider[index]
                      : upcomingMedProvider[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: InkWell(
                      onTap: () {
                        context.push('/medicineDetail', extra: data);
                      },
                      child: customContainer(
                        verticalPadding: 10,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                spacing: 1,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data.name,
                                    style: AppTextSize.titleLarge(context),
                                  ),
                                  Text(
                                    'Expiry Date : ${data.expiryDate.toString().split(' ')[0]}',
                                    style: AppTextSize.greyTextSmall(context),
                                  ),
                                ],
                              ),
                            ),
                            daysLeftFunction(data) < 0
                                ? tagBox(
                                    titleColor: Colors.white,
                                    title: 'Expired',
                                    bgColor: Colors.red,
                                    context: context,
                                  )
                                : tagBox(
                                    title:
                                        '${daysLeftFunction(data)}-Days Warning',
                                    bgColor: Colors.orange,
                                    context: context,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
