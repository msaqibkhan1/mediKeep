import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';

final upcomingMedicineProvider = Provider<List<MedicineModel>>((ref) {
  final medicine = ref.watch(medicineProvider).asData?.value ?? [];

  final now = DateTime.now();
  final todayDate = DateTime(now.year, now.month, now.day);
  final upcoming = medicine.where((medicine) {
    final expiry = medicine.expiryDate;
    final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

    final daysLeft = expiryDate.difference(todayDate).inDays;

    return daysLeft >= 0 && daysLeft <= 30;
  }).toList();

  upcoming.sort((a, b) => daysLeftFunction(a).compareTo(daysLeftFunction(b)));

  return upcoming;
});

int daysLeftFunction(MedicineModel medicine) {
  final now = DateTime.now();
  final todayDate = DateTime(now.year, now.month, now.day);

  final expiry = medicine.expiryDate;
  final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

  final daysLeft = expiryDate.difference(todayDate).inDays;

  return daysLeft;
}

// get medicine status
String getMedicineExpiryStatus(MedicineModel medicine) {
  final daysLeft = daysLeftFunction(medicine);

  if (daysLeft <= 0) {
    return 'expired';
  } else if (daysLeft <= 30) {
    return 'upcoming';
  } else {
    return 'good';
  }
}
