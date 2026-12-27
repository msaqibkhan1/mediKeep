class MedicineInfoModel {
  final int? id;
  final String medicineName;
  final String genericName;
  final String dosageForm;
  final String indication;
  final String createdAt;

  MedicineInfoModel({
    this.id,
    required this.medicineName,
    required this.genericName,
    required this.dosageForm,
    required this.indication,
    required this.createdAt,
  });

  // API JSON → Dart Model
  factory MedicineInfoModel.fromJson(Map<String, dynamic> json) {
    final openFda = json['openfda'] as Map<String, dynamic>? ?? {};

    return MedicineInfoModel(
      medicineName:
          (openFda['brand_name'] as List?)?.firstOrNull?.toString() ?? '',
      genericName:
          (openFda['generic_name'] as List?)?.firstOrNull?.toString() ?? '',
      dosageForm:
          (openFda['dosage_form'] as List?)?.firstOrNull?.toString() ?? '',
      indication: (json['indications_and_usage'] as List?)?.join('\n') ?? '',
      createdAt: DateTime.now().toIso8601String(),
    );
  }

  // SQLite Map → Dart Model
  factory MedicineInfoModel.fromMap(Map<String, dynamic> map) {
    return MedicineInfoModel(
      id: map['id'] as int?,
      medicineName: map['medicineName'] ?? '',
      genericName: map['genericName'] ?? '',
      dosageForm: map['dosageForm'] ?? '',
      indication: map['indication'] ?? '',
      createdAt: map['createdAt'] ?? '',
    );
  }

  // Dart Model → SQLite Map
  Map<String, dynamic> toMap() {
    return {
      'medicineName': medicineName,
      'genericName': genericName,
      'dosageForm': dosageForm,
      'indication': indication,
      'createdAt': createdAt,
    };
  }
}
