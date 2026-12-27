import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
import 'package:medikeep/features/community/data/services/blood_services.dart';

class BloodRepository {
  final BloodServices bloodServices;

  BloodRepository(this.bloodServices);

  // Add Blood Post
  Future<void> addBloodPost(BloodPostModel bloodPost) async {
    await bloodServices.addBloodPost(bloodPost);
  }

  // Get Blood Post
  Stream<List<BloodPostModel>> getBloodPost() {
    return bloodServices.getBloodPost();
  }

  // Delete Blood Post
  Future<void> deletePost(String id) async {
    return bloodServices.deletePost(id);
  }
}
