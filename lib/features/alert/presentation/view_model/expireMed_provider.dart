import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';

final expiredMedicineProvider = Provider<List<MedicineModel>>((ref) {
  final medicines = ref.watch(medicineProvider).asData?.value ?? [];

  final today = DateTime.now();
  final todayDate = DateTime(today.year, today.month, today.day);

  return medicines.where((medicine) {
    final expiry = medicine.expiryDate;
    final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

    return expiryDate.isBefore(todayDate);
  }).toList();
});
