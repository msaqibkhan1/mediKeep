import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/utils/app_toast.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_provider.dart';
import 'package:medikeep/features/medicine/presentation/view_model/medicine_utility_provider.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';
import 'package:medikeep/shared/widgets/textField_widget.dart';

import '../../../../core/constant/app_color.dart';
import '../../../../shared/widgets/customDropDown.dart';

class AddMedicineScreen extends ConsumerStatefulWidget {
  final MedicineModel? medicine;

  const AddMedicineScreen({super.key, this.medicine});

  @override
  ConsumerState<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends ConsumerState<AddMedicineScreen> {
  final formList = ['Tablet', 'Syrup', 'Capsule', 'Injection'];
  final strengthList = ['mg', 'gram'];

  DateTime? pickDate;

  //for update medicine
  DateTime? updateDate;

  final formKey = GlobalKey<FormState>();
  var nameController = TextEditingController();
  var strengthController = TextEditingController();
  var quantityController = TextEditingController();
  var notesController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    notesController.dispose();
    nameController.dispose();
    strengthController.dispose();
    quantityController.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.medicine != null) {
      nameController.text = widget.medicine!.name;
      strengthController.text = widget.medicine!.strength ?? '';
      quantityController.text = widget.medicine!.quantity.toString();
      notesController.text = widget.medicine!.notes ?? '';
      updateDate = widget.medicine!.expiryDate;

      Future.microtask(() {
        ref.read(formListProvider.notifier).state = widget.medicine!.form;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final formProvider = ref.watch(formListProvider);
    final dateProvider = ref.watch(datePickerProvider);
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
        child: ElevatedButton(
          onPressed: () async {
            if (formKey.currentState!.validate()) {
              final medicine = widget.medicine == null
                  ? MedicineModel(
                      name: nameController.text,
                      strength: strengthController.text,
                      form: formProvider,
                      quantity: int.parse(quantityController.text.trim()),
                      expiryDate: DateTime.parse(dateProvider),
                      createdAt: DateTime.now(),
                      notes: notesController.text,
                    )
                  : MedicineModel(
                      id: widget.medicine!.id,
                      name: nameController.text,
                      strength: strengthController.text,
                      form: formProvider,
                      quantity: int.parse(quantityController.text.trim()),
                      expiryDate: updateDate == null
                          ? DateTime.parse(dateProvider)
                          : updateDate!,
                      createdAt: DateTime.now(),
                      notes: notesController.text,
                    );
              widget.medicine == null
                  ? await ref
                        .read(medicineProvider.notifier)
                        .addMedicine(medicine)
                  : await ref
                        .read(medicineProvider.notifier)
                        .updateMedicine(medicine);
              if (!context.mounted) return;
              widget.medicine == null
                  ? Navigator.pop(context)
                  : context.go('/home');
            } else {
              AppToast.showToast('Please fill the required fields');
            }
          },
          child: widget.medicine == null
              ? Text('Save Medicine Record')
              : Text('Update Medicine Record'),
        ),
      ),
      appBar: AppBar(
        title: widget.medicine == null
            ? Text('Add New Medicine')
            : Text('Update Medicine'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customTextField(
                  title: 'Medicine Name',
                  hintText: 'e.g. Amoxicillin',
                  controller: nameController,
                  context: context,
                ),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: customTextField(
                        title: 'Strength',
                        hintText: 'e.g. 500 mg',
                        controller: strengthController,
                        isRequired: false,
                        context: context,
                      ),
                    ),
                    Expanded(
                      child: customDropDown(
                        value: formProvider,
                        listName: formList,
                        onChanged: (newValue) {
                          ref.read(formListProvider.notifier).state = newValue!;
                        },
                        label: 'Form',
                        context: context,
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: customTextField(
                        textInputType: TextInputType.number,
                        title: 'Quantity',
                        hintText: 'e.g. 20',
                        controller: quantityController,
                        context: context,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Expiry Date',
                            style: AppTextSize.titleSmall(context),
                          ),
                          InkWell(
                            onTap: () async {
                              setState(() {
                                updateDate = null;
                              });
                              pickDate = await datePicker(context);
                              ref.read(datePickerProvider.notifier).state =
                                  pickDate.toString();
                            },
                            child: customContainer(
                              verticalPadding: 10,
                              child: pickDate == null
                                  ? updateDate == null
                                        ? Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Select Date',
                                                style:
                                                    AppTextSize.greyTextMedium(
                                                      context,
                                                    ),
                                              ),
                                              Icon(
                                                Icons.calendar_month,
                                                size: 19,
                                                color: AppColor.mainColor,
                                              ),
                                            ],
                                          )
                                        : Text(
                                            updateDate.toString().split(' ')[0],
                                          )
                                  : Text(dateProvider.split(' ')[0]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                customTextField(
                  maxLines: 4,
                  title: 'Notes/Instruction',
                  hintText: 'e.g. For fever',
                  controller: notesController,
                  isRequired: false,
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
