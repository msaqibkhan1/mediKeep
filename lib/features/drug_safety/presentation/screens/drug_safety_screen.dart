import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/app_color.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

import '../view_model/drug_safety_provider.dart';

class DrugSafetyScreen extends ConsumerStatefulWidget {
  const DrugSafetyScreen({super.key});

  @override
  ConsumerState<DrugSafetyScreen> createState() => _DrugSafetyScreenState();
}

class _DrugSafetyScreenState extends ConsumerState<DrugSafetyScreen> {
  final TextEditingController _searchController = TextEditingController();

  Timer? _debounce;

  void _searchMedicine() {
    _debounce?.cancel();

    final name = _searchController.text.trim();

    if (name.length >= 2) {
      ref.read(drugSafetyProvider.notifier).searchMedicine(name);
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    final name = value.trim();

    if (name.length < 2) {
      ref.read(drugSafetyProvider.notifier).clearSearch();
      setState(() {});
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        ref.read(drugSafetyProvider.notifier).searchMedicine(name);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final medicineState = ref.watch(drugSafetyProvider);

    return Scaffold(
      appBar: AppBar(title: Text('openFDA Medicine Lookup')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          child: Column(
            spacing: 15,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Search official US FDA database for generic packaging information.',
                style: AppTextSize.greyTextMedium(context),
              ),
              Row(
                children: [
                  Expanded(
                    child: customContainer(
                      verticalPadding: 0,
                      child: TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _searchMedicine(),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          border: InputBorder.none,
                          hintText: 'Amoxicillin',
                          hintStyle: AppTextSize.greyTextMedium(context),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  SizedBox(
                    width: 95,
                    height: 40,
                    child: customButton(
                      verticalPadding: 4,
                      isOpacity: false,
                      buttonColor: AppColor.secondaryColor,
                      onTap: () =>
                          medicineState.isLoading ? null : _searchMedicine,
                      title: 'Search',
                      context: context,
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF8F6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFB7E4DC)),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Source: ',
                              style: TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 12.5,
                              ),
                            ),
                            TextSpan(
                              text: 'openFDA Public Dataset',
                              style: TextStyle(
                                color: Color(0xFF111827),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.open_in_new, size: 16, color: Color(0xFF1F2937)),
                  ],
                ),
              ),
              Text(
                'SEARCH RESULTS',
                style: AppTextSize.greyTextMedium(context),
              ),
              Expanded(
                child: medicineState.when(
                  data: (medicines) {
                    if (_searchController.text.trim().length < 2) {
                      return const Center(
                        child: Text(
                          'Search for a medicine to see information.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF8492A6),
                          ),
                        ),
                      );
                    }

                    if (medicines.isEmpty) {
                      return Center(
                        child: Column(
                          spacing: 10,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.emoji_emotions,
                              size: 42,
                              color: Colors.green,
                            ),
                            Text(
                              'No medicine information found.',
                              style: AppTextSize.greyTextMedium(context),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      physics: BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: medicines.length,
                      itemBuilder: (context, index) {
                        final medicine = medicines[index];
                        final title = medicine.medicineName.isEmpty
                            ? medicine.genericName
                            : medicine.medicineName;
                        final subtitleParts = <String>[
                          if (medicine.genericName.isNotEmpty)
                            medicine.genericName,
                          if (medicine.dosageForm.isNotEmpty)
                            medicine.dosageForm,
                        ];

                        return InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            context.push('/drugDetails', extra: medicine);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: customContainer(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: AppTextSize.titleSmall(context),
                                  ),
                                  if (subtitleParts.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      subtitleParts.join(' • '),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(
                    child: Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 38,
                          color: Colors.redAccent,
                        ),
                        const Text(
                          'Unable to load medicine information.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13),
                        ),
                        customButton(
                          buttonColor: AppColor.secondaryColor,
                          onTap: _searchMedicine,
                          title: 'Try Again',
                          context: context,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
