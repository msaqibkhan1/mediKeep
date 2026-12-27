import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/data/repository/medicine_repository.dart';
import 'package:medikeep/features/medicine/data/service/medicine_service.dart';

import '../../../../core/notification/notification_service.dart';

//Service Provider
final medicineServicesProvider = Provider<MedicineService>((ref) {
  return MedicineService();
});

// Repository Provider
final medicineRepositoryProvider = Provider<MedicineRepository>((ref) {
  final service = ref.watch(medicineServicesProvider);

  return MedicineRepository(medicineService: service);
});

// Medicine Notifier
class MedicineNotifier extends AsyncNotifier<List<MedicineModel>> {
  late MedicineRepository _repository;

  final NotificationService _notification = NotificationService();

  @override
  Future<List<MedicineModel>> build() async {
    _repository = ref.watch(medicineRepositoryProvider);

    final medicines = await _repository.getAllMedicine();

    await _updateExpiryNotification(medicines);

    return medicines;
  }

  // Schedule expiry reminder
  Future<void> _updateExpiryNotification(
      List<MedicineModel> medicines,
      ) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final upcomingMedicines = medicines.where((medicine) {
      final expiry = medicine.expiryDate;
      final expiryDate = DateTime(
        expiry.year,
        expiry.month,
        expiry.day,
      );

      final daysLeft = expiryDate.difference(today).inDays;

      return daysLeft >= 0 && daysLeft <= 30;
    }).toList();

    await _notification.scheduleExpiryReminder(upcomingMedicines);
  }

  // READ
  Future<void> getAllMedicine() async {
    state = await AsyncValue.guard(() async {
      final medicines = await _repository.getAllMedicine();

      await _updateExpiryNotification(medicines);

      return medicines;
    });
  }

  // INSERT
  Future<void> addMedicine(MedicineModel medicine) async {
    try {
      await _repository.addMedicine(medicine);
      await getAllMedicine();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  // UPDATE
  Future<void> updateMedicine(MedicineModel medicine) async {
    try {
      await _repository.updateMedicine(medicine);
      await getAllMedicine();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  // DELETE
  Future<void> deleteMedicine(int id) async {
    try {
      await _repository.deleteMedicine(id);
      await getAllMedicine();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final medicineProvider =
    AsyncNotifierProvider<MedicineNotifier, List<MedicineModel>>(
      MedicineNotifier.new,
    );
