// import 'dart:async';
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
// import 'package:medikeep/features/community/data/repositories/blood_repository.dart';
// import 'package:medikeep/features/community/data/services/blood_services.dart';
//
// final bloodServiceProvider = Provider<BloodServices>((ref) {
//   return BloodServices();
// });
//
// final bloodRepositoryProvider = Provider<BloodRepository>((ref) {
//   return BloodRepository(ref.read(bloodServiceProvider));
// });
//
// class BloodNotifier extends AsyncNotifier<List<BloodPostModel>> {
//   @override
//   Future<List<BloodPostModel>> build() async {
//     return ref.read(bloodRepositoryProvider).getBloodPost().first;
//   }
//
//   Future<void> addBloodPost(BloodPostModel bloodPost) async {
//     await ref.read(bloodRepositoryProvider).addBloodPost(bloodPost);
//   }
//
//   Stream<List<BloodPostModel>> getBloodPost() {
//     return ref.read(bloodRepositoryProvider).getBloodPost();
//   }
//
//   Future<void> deletePost(String id) async {
//     await ref.read(bloodRepositoryProvider).deletePost(id);
//   }
// }
//
// final bloodProvider =
//     AsyncNotifierProvider<BloodNotifier, List<BloodPostModel>>(
//       BloodNotifier.new,
//     );


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
import 'package:medikeep/features/community/data/repositories/blood_repository.dart';
import 'package:medikeep/features/community/data/services/blood_services.dart';

final bloodServiceProvider = Provider<BloodServices>((ref) {
  return BloodServices();
});

final bloodRepositoryProvider = Provider<BloodRepository>((ref) {
  return BloodRepository(ref.read(bloodServiceProvider));
});

class BloodNotifier extends StreamNotifier<List<BloodPostModel>> {
  @override
  Stream<List<BloodPostModel>> build() {
    return ref.read(bloodRepositoryProvider).getBloodPost();
  }

  Future<void> addBloodPost(BloodPostModel bloodPost) async {
    await ref.read(bloodRepositoryProvider).addBloodPost(bloodPost);
  }

  Future<void> deletePost(String id) async {
    await ref.read(bloodRepositoryProvider).deletePost(id);
  }
}

final bloodProvider =
StreamNotifierProvider<BloodNotifier, List<BloodPostModel>>(
  BloodNotifier.new,
);
