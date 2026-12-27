class MedicineModel {
  final int? id;
  final String name;
  final String? strength;
  final String form;
  final int quantity;
  final DateTime expiryDate;
  final String? notes;
  final DateTime createdAt;

  MedicineModel({
    this.id,
    required this.name,
    this.strength,
    required this.form,
    required this.quantity,
    required this.expiryDate,
    this.notes,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'strength': strength,
      'form': form,
      'quantity': quantity,
      'expiryDate': expiryDate.toIso8601String(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory MedicineModel.fromMap(Map<String, dynamic> map) {
    return MedicineModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      strength: map['strength'] as String?,
      form: map['form'] as String,
      quantity: map['quantity'] as int,
      notes: map['notes'] as String?,
      expiryDate: DateTime.parse(map['expiryDate'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
