import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../models/medicine_info_model.dart';

class OpenFdaApiService {
  final Dio _dio;

  OpenFdaApiService(this._dio);

  Future<List<MedicineInfoModel>> searchMedicine({
    required String medicineName,
  }) async {
    try {
      final response = await _dio.get(
        '/drug/label.json',
        queryParameters: {
          'search':
              'openfda.brand_name:"$medicineName" OR openfda.generic_name:"$medicineName"',
          'limit': 5,
        },
      );

      final results = response.data['results'] as List<dynamic>? ?? [];

      return results.map((item) {
        return MedicineInfoModel.fromJson(item as Map<String, dynamic>);
      }).toList();
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        return [];
      }
      rethrow;
    }
  }
}
