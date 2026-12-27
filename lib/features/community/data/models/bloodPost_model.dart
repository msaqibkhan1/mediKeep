class BloodPostModel {
  final String id;
  final String name;
  final String bloodGroup;
  final String city;
  final String contactNumber;
  final String postType;
  final String createdAt;

  BloodPostModel({
    required this.id,
    required this.name,
    required this.bloodGroup,
    required this.city,
    required this.contactNumber,
    required this.createdAt,
    required this.postType,
  });

  // Dart Model → Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'bloodGroup': bloodGroup,
      'city': city,
      'contactNumber': contactNumber,
      'createdAt': createdAt,
      'postType': postType,
    };
  }

  // Firestore → Dart Model
  factory BloodPostModel.fromFirestore(Map<String, dynamic> data) {
    return BloodPostModel(
      id: data['id'],
      name: data['name'],
      bloodGroup: data['bloodGroup'],
      city: data['city'],
      contactNumber: data['contactNumber'],
      postType: data['postType'],
      createdAt: data['createdAt'],
    );
  }
}
