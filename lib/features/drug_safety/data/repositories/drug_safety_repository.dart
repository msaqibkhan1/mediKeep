import '../models/medicine_info_model.dart';
import '../services/medicine_catalog_service.dart';
import '../services/openfda_api_service.dart';

class DrugSafetyRepository {
  final MedicineCatalogService _catalogService;
  final OpenFdaApiService _apiService;

  DrugSafetyRepository({
    required MedicineCatalogService catalogService,
    required OpenFdaApiService apiService,
  }) : _catalogService = catalogService,
       _apiService = apiService;

  // Search medicine: Local First, API Second
  Future<List<MedicineInfoModel>> searchMedicine({
    required String medicineName,
  }) async {
    // Step 1: Search in local SQLite database
    final localResults = await _catalogService.searchLocalMedicine(
      medicineName,
    );

    // If found locally remove duplicates and return
    if (localResults.isNotEmpty) {
      return removeDuplicates(localResults);
    }

    // If not found locally search through API
    final apiResults = await _apiService.searchMedicine(
      medicineName: medicineName,
    );

    // Remove duplicate API records
    final uniqueResults = removeDuplicates(apiResults);

    // Save unique API results in local database
    for (final medicine in uniqueResults) {
      await _catalogService.saveMedicineToCatalog(medicine);
    }

    // Return unique results
    return uniqueResults;
  }

  // Remove duplicate medicines
  List<MedicineInfoModel> removeDuplicates(List<MedicineInfoModel> medicines) {
    final uniqueMedicines = <String, MedicineInfoModel>{};

    for (final medicine in medicines) {
      final key = [
        medicine.medicineName.trim().toLowerCase(),
        medicine.genericName.trim().toLowerCase(),
        medicine.dosageForm.trim().toLowerCase(),
      ].join('|');

      uniqueMedicines.putIfAbsent(key, () => medicine);
    }

    return uniqueMedicines.values.toList();
  }
}
