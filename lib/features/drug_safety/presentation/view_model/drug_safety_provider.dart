import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/medicine_info_model.dart';
import '../../data/repositories/drug_safety_repository.dart';
import '../../data/services/medicine_catalog_service.dart';
import '../../data/services/openfda_api_service.dart';
import '../../../../core/network/dio_client.dart';

// API Service Provider
final openFdaApiServiceProvider = Provider<OpenFdaApiService>((ref) {
  return OpenFdaApiService(DioClient().dio);
});

// Local SQLite Service Provider
final medicineCatalogServiceProvider = Provider<MedicineCatalogService>((ref) {
  return MedicineCatalogService();
});

// Repository Provider
final drugSafetyRepositoryProvider = Provider<DrugSafetyRepository>((ref) {
  return DrugSafetyRepository(
    catalogService: ref.watch(medicineCatalogServiceProvider),
    apiService: ref.watch(openFdaApiServiceProvider),
  );
});

// Medicine Search Provider
final drugSafetyProvider =
    AsyncNotifierProvider<DrugSafetyNotifier, List<MedicineInfoModel>>(
      DrugSafetyNotifier.new,
    );

class DrugSafetyNotifier extends AsyncNotifier<List<MedicineInfoModel>> {
  late DrugSafetyRepository _repository;

  @override
  Future<List<MedicineInfoModel>> build() async {
    _repository = ref.watch(drugSafetyRepositoryProvider);
    return [];
  }

  int _searchRequestId = 0;

  // Search Medicine
  Future<void> searchMedicine(String medicineName) async {
    final requestId = ++_searchRequestId;

    state = const AsyncLoading();

    try {
      final results = await _repository.searchMedicine(
        medicineName: medicineName,
      );

      // Ignore an old search response.
      if (requestId == _searchRequestId) {
        state = AsyncData(results);
      }
    } catch (error, stackTrace) {
      if (requestId == _searchRequestId) {
        state = AsyncError(error, stackTrace);
      }
    }
  }

  // Clear Search Results
  void clearSearch() {
    _searchRequestId++;
    state = const AsyncData([]);
  }
}
