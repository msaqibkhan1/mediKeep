import 'package:medikeep/core/database/database_helper.dart';
import '../models/medicine_info_model.dart';

class MedicineCatalogService {
  final DatabaseHelper _databaseHelper;

  MedicineCatalogService({DatabaseHelper? databaseHelper})
    : _databaseHelper = databaseHelper ?? DatabaseHelper.instance;

  // Search medicine in local database
  Future<List<MedicineInfoModel>> searchLocalMedicine(
    String medicineName,
  ) async {
    final db = await _databaseHelper.database;

    final result = await db.query(
      'medicine_catalog',
      where: 'medicineName LIKE ? OR genericName LIKE ?',
      whereArgs: ['%$medicineName%', '%$medicineName%'],
    );

    return result.map((data) {
      return MedicineInfoModel.fromMap(data);
    }).toList();
  }

  // Save API medicine information in local database
  Future<int> saveMedicineToCatalog(MedicineInfoModel medicine) async {
    final db = await _databaseHelper.database;

    return await db.insert('medicine_catalog', medicine.toMap());
  }
}
