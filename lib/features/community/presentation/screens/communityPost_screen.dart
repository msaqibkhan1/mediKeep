import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/core/utils/app_toast.dart';
import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
import 'package:medikeep/features/community/data/services/blood_services.dart';
import 'package:medikeep/features/community/presentation/view_models/blood_provider.dart';
import 'package:medikeep/features/community/presentation/view_models/community_utility_provider.dart';
import 'package:medikeep/shared/widgets/textField_widget.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';

import '../../../../shared/widgets/customDropDown.dart';

class CommunityPostScreen extends ConsumerStatefulWidget {
  const CommunityPostScreen({super.key});

  @override
  ConsumerState<CommunityPostScreen> createState() =>
      _CommunityPostScreenState();
}

class _CommunityPostScreenState extends ConsumerState<CommunityPostScreen> {
  final formKey = GlobalKey<FormState>();
  var nameController = TextEditingController();

  final bloodList = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O-', 'O+'];
  final typeList = ['Donor', 'Receiver'];

  var areaController = TextEditingController();
  var contactController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bloodListPro = ref.watch(bloodListProvider);
    final typeListPro = ref.watch(typeListProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Create Donor Post')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: formKey,
            child: Column(
              spacing: 15,
              children: [
                customTextField(
                  title: 'Name',
                  hintText: 'e.g. Saqib',
                  controller: nameController,
                  context: context,
                ),
                customDropDown(
                  value: bloodListPro,
                  listName: bloodList,
                  onChanged: (newValue) {
                    ref.read(bloodListProvider.notifier).state = newValue!;
                  },
                  label: 'Blood Group',
                  context: context,
                ),

                customTextField(
                  title: 'General Area/City',
                  hintText: 'e.g. Peshawar,Charsadda',
                  controller: areaController,
                  context: context,
                ),
                customDropDown(
                  value: typeListPro,
                  listName: typeList,
                  onChanged: (newValue) {
                    ref.read(typeListProvider.notifier).state = newValue!;
                  },
                  label: 'PostType',
                  context: context,
                ),
                customTextField(
                  textInputType: TextInputType.number,
                  title: 'Contact Number (Optional)',
                  hintText: 'e.g. 0303xxxxxxx',
                  controller: contactController,
                  context: context,
                ),
                SizedBox(height: 10),
                customButton(
                  title: 'Publish Donor Listing',
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      final bloodPost = BloodPostModel(
                        id: BloodServices().currentUser!,
                        name: nameController.text,
                        bloodGroup: bloodListPro,
                        city: areaController.text,
                        contactNumber: contactController.text,
                        createdAt: DateTime.now().toString(),
                        postType: typeListPro,
                      );
                      ref.read(bloodProvider.notifier).addBloodPost(bloodPost);
                      Navigator.pop(context);
                    } else {
                      AppToast.showToast('Please fill the required field');
                    }
                  },
                  context: context,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
