import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/data/service/medicine_service.dart';

class MedicineRepository {
  final MedicineService _medicineService;

  MedicineRepository({MedicineService? medicineService})
    : _medicineService = medicineService ?? MedicineService();

  //CREATE
  Future<int> addMedicine(MedicineModel medicine) async {
    if (medicine.quantity < 0) {
      throw ArgumentError('Quantity cannot be negative');
    }
    return await _medicineService.insertMedicine(medicine);
  }

  //READ
  Future<List<MedicineModel>> getAllMedicine() async {
    return await _medicineService.getAllMedicine();
  }

  //UPDATE
  Future<int> updateMedicine(MedicineModel medicine) async {
    if (medicine.id == null) {
      throw ArgumentError('id is required');
    }

    if (medicine.quantity < 0) {
      throw ArgumentError('Quantity cannot be negative');
    }

    return await _medicineService.updateMedicines(medicine);
  }

  // DELETE

  Future<int> deleteMedicine(int id) async {
    return await _medicineService.deleteMedicine(id);
  }
}
