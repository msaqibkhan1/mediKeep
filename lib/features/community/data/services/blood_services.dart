import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:medikeep/features/community/data/models/bloodPost_model.dart';

class BloodServices {
  final _bloodCollection = FirebaseFirestore.instance.collection('blood');
  final currentUser = FirebaseAuth.instance.currentUser?.uid;

  Future<void> addBloodPost(BloodPostModel bloodPost) async {
    await _bloodCollection.doc(currentUser).set(bloodPost.toMap());
  }

  Stream<List<BloodPostModel>> getBloodPost() {
    return _bloodCollection.snapshots().map((data) {
      return data.docs.map((e) {
        return BloodPostModel.fromFirestore(e.data(),);
      }).toList();
    });
  }

  Future<void> deletePost(String id) async {
    await _bloodCollection.doc(id).delete();
  }
}
