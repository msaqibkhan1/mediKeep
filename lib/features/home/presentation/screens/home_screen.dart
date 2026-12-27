import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/app_color.dart';
import 'package:medikeep/features/alert/presentation/view_model/expireMed_provider.dart';
import 'package:medikeep/features/alert/presentation/view_model/upcomingMed_provider.dart';
import 'package:medikeep/features/home/presentation/widgets/banner.dart';
import 'package:medikeep/features/home/presentation/widgets/customBox.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_utility_provider.dart';
import 'package:medikeep/features/medicine/presentation/widgets/medicineBox_widget.dart';

import '../../../../core/constant/text_size.dart';
import '../../../../core/utils/typing_text.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medProvider = ref.watch(medicineProvider);
    final filterMedProvider = ref.watch(filterMedicineProvider);

    final upcomingProvider = ref.watch(upcomingMedicineProvider);
    final nearestMed = upcomingProvider.isNotEmpty
        ? upcomingProvider.first
        : null;

    final nearestDaysLeft = nearestMed != null
        ? daysLeftFunction(nearestMed)
        : null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello Boss',
                            style: AppTextSize.greyTextLarge(context),
                          ),
                          Text(
                            'Medicine Cabinet',
                            style: AppTextSize.headingMedium(context),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.push('/drugScreen');
                      },
                      icon: Icon(Icons.search_rounded, color: Colors.red),
                    ),
                    IconButton(
                      onPressed: () {
                        context.push('/settingScreen');
                      },
                      icon: Icon(Icons.settings, color: Colors.red),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                GridView(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisExtent: 90,
                  ),
                  children: [
                    medProvider.when(
                      data: (data) {
                        return customStateCard(
                          context: context,
                          title: 'Total',
                          value: data.length.toString(),
                          subtitle: 'Medicines',
                        );
                      },
                      error: (error, stack) => Text('data'),
                      loading: () => CircularProgressIndicator(),
                    ),
                    customStateCard(
                      bgColor: AppColor.upComingBoxColor,
                      valueColor: AppColor.upcomingTextColor,
                      subtitleColor: AppColor.upcomingTextColor,
                      context: context,
                      title: 'Upcoming',
                      value: ref
                          .watch(upcomingMedicineProvider)
                          .length
                          .toString(),
                      subtitle: 'Next 30 Days',
                    ),
                    customStateCard(
                      bgColor: AppColor.expireBoxColor,
                      valueColor: AppColor.expireTextColor,
                      subtitleColor: AppColor.expireTextColor,
                      context: context,
                      title: 'Expired',
                      value: ref
                          .watch(expiredMedicineProvider)
                          .length
                          .toString(),
                      subtitle: 'Action Needed',
                    ),
                  ],
                ),
                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [],
                ),

                // Alert Banner
                nearestMed != null
                    ? banner(
                        title:
                            '${nearestMed.name.toUpperCase()} ${nearestMed.strength}',
                        subTitle:
                            'Expires in $nearestDaysLeft days(${nearestMed.expiryDate.toString().split(' ')[0]})',
                        context: context,
                        onTap: () {
                          context.push('/medicineDetail', extra: nearestMed);
                        },
                      )
                    : banner(
                        title: 'WELCOME',
                        subTitle: 'To Medikeep app',
                        context: context,
                        onTap: () {},
                      ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 0.0,
                    horizontal: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'RECENT INVENTORY',
                        style: AppTextSize.titleLarge(context),
                      ),
                      TextButton(
                        onPressed: () {
                          context.push('/medicineScreen');
                        },
                        child: Text('See All'),
                      ),
                    ],
                  ),
                ),
                filterMedProvider.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 30.0),
                        child: Center(
                          child: TypingText(
                            text:
                                'No Medicines Found 💊\nYour medicine cabinet is empty. \nAdd your first medicine to get started!',
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: filterMedProvider.length > 4
                            ? 4
                            : filterMedProvider.length,
                        itemBuilder: (context, index) {
                          final medData = filterMedProvider[index];
                          return medicineBox(
                            context: context,
                            title: medData.name,
                            quantity:
                                "Quantity : ${medData.quantity.toString()}",
                            expiryDate:
                                'Exp : ${medData.expiryDate.toString().split(' ')[0]}',
                            tagValue: getMedicineExpiryStatus(medData),
                            onTap: () {
                              context.push('/medicineDetail', extra: medData);
                            },
                          );
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.mainColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          context.push('/addMedicine');
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
