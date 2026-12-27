import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/app_color.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/utils/typing_text.dart';
import 'package:medikeep/features/alert/presentation/view_model/upcomingMed_provider.dart';
import 'package:medikeep/features/medicine/presentation/screens/medicineDetail_screen.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_utility_provider.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

import '../../data/models/medicine_model.dart';
import '../../data/repository/medicine_repository.dart';
import '../widgets/medicineBox_widget.dart';

class MedicineScreen extends ConsumerWidget {
  const MedicineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterMedProvider = ref.watch(filterMedicineProvider);
    final query = ref.watch(searchMedicineProvider).trim().toLowerCase();
    final filterSearch = filterMedProvider.where((med) {
      return med.name.trim().toLowerCase().contains(query);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text('Medicine Inventory'),
        actionsPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        actions: [
          customButton(
            title: '+ Add',
            verticalPadding: 5,
            context: context,
            onTap: () {
              context.push('addMedicine');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            customContainer(
              horizontalPadding: 12,
              child: Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.search_rounded,
                    color: AppColor.greyText,
                    size: 20,
                  ),
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        ref.read(searchMedicineProvider.notifier).state = value;
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Search medicines by name...',
                        hintStyle: AppTextSize.greyTextLarge(
                          context,
                        ).copyWith(fontStyle: FontStyle.italic),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            filterSearch.isEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: Center(
                      child: TypingText(
                        text:
                            'No Medicines Found 💊\nYour medicine cabinet is empty. \nAdd your first medicine to get started!',
                      ),
                    ),
                  )
                : Expanded(
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: filterSearch.length,
                      itemBuilder: (context, index) {
                        final medData = filterSearch[index];
                        return medicineBox(
                          context: context,
                          title: medData.name,
                          quantity: "Quantity : ${medData.quantity.toString()}",
                          expiryDate:
                              'Exp : ${medData.expiryDate.toString().split(' ')[0]}',
                          tagValue: getMedicineExpiryStatus(medData),
                          onTap: () {
                            context.push('/medicineDetail', extra: medData);
                          },
                        );
                      },
                    ),
                  ),

            // Expanded(
            //   child: medProvider.when(
            //     data: (data) {
            //
            //
            //     },
            //     error: (error, stack) => Text('data'),
            //     loading: () => CircularProgressIndicator(),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
