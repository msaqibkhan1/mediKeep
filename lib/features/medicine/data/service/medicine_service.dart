import 'package:medikeep/core/database/database_helper.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';

class MedicineService {
  final DatabaseHelper _databaseHelper;

  MedicineService({DatabaseHelper? databaseHelper})
    : _databaseHelper = databaseHelper ?? DatabaseHelper.instance;

  // CREATE
  Future<int> insertMedicine(MedicineModel medicine) async {
    final db = await _databaseHelper.database;
    final data = medicine.toMap();
    data.remove('id');

    return await db.insert('medicines', data);
  }

  // READ
  Future<List<MedicineModel>> getAllMedicine() async {
    final db = await _databaseHelper.database;

    final result = await db.query('medicines', orderBy: 'createdAt DESC');

    return result.map((data) {
      return MedicineModel.fromMap(data);
    }).toList();
  }

  // UPDATE
  Future<int> updateMedicines(MedicineModel medicine) async {
    if (medicine.id == null) {
      throw ArgumentError('medicine id is required');
    }
    final db = await _databaseHelper.database;

    final data = medicine.toMap();
    data.remove('id');

    return await db.update(
      'medicines',
      data,
      where: 'id = ?',
      whereArgs: [medicine.id],
    );
  }

  //DELETE
  Future<int> deleteMedicine(int id) async {
    final db = await _databaseHelper.database;

    return db.delete('medicines', where: 'id = ?', whereArgs: [id]);
  }
}
