import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:path/path.dart';

import '../../../alert/presentation/view_model/upcomingMed_provider.dart';
import 'medicine_provider.dart';

final formListProvider = StateProvider.autoDispose<String>((ref) {
  return 'Tablet';
});


// For Date

Future<DateTime?> datePicker(BuildContext context) {
  return showDatePicker(
    initialDate: DateTime.now(),
    context: context,
    firstDate: DateTime(2010),
    lastDate: DateTime(2080),
  );
}

final datePickerProvider = StateProvider<String>((ref) {
  return '---';
});

// For Search

final searchMedicineProvider = StateProvider<String>((ref) {
  return '';
});


// for filter the medicine data

final filterMedicineProvider = Provider<List<MedicineModel>>((ref) {
  final medicine = ref.watch(medicineProvider).asData?.value ?? [];

  final now = DateTime.now();
  final todayDate = DateTime(now.year, now.month, now.day);
  final upcoming = medicine.where((medicine) {
    final expiry = medicine.expiryDate;
    final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

    final daysLeft = expiryDate.difference(todayDate).inDays;

    return daysLeft >= 0;
  }).toList();

  return upcoming;
});