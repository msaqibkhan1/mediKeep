import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/medicine_info_model.dart';

class DrugDetailsScreen extends StatelessWidget {
  final MedicineInfoModel medicine;

  const DrugDetailsScreen({super.key, required this.medicine});

  static const Color primaryColor = Color(0xFF16A6A1);
  static const Color headingColor = Color(0xFF17324D);
  static const Color textColor = Color(0xFF526579);

  // Reusable information section
  Widget _detailSection({
    required String title,
    required String? value,
    required IconData icon,
  }) {
    if (value == null || value.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDCE4EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: primaryColor),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: headingColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            value,
            style: const TextStyle(fontSize: 11, height: 1.6, color: textColor),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F8FA),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back, color: headingColor),
        ),
        title: const Text(
          'FDA Record Details',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: headingColor,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Basic Medicine Information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: const Color(0xFFDCE4EC)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F7F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'openFDA Official Record',
                        style: TextStyle(
                          fontSize: 9,
                          color: Color(0xFF168C84),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      medicine.medicineName.isNotEmpty
                          ? medicine.medicineName
                          : medicine.genericName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: headingColor,
                      ),
                    ),

                    if (medicine.genericName.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Text(
                        'Generic Name: ${medicine.genericName}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],

                    if (medicine.dosageForm.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Text(
                        'Dosage Form: ${medicine.dosageForm}',
                        style: const TextStyle(fontSize: 11, color: textColor),
                      ),
                    ],
                    if (medicine.indication.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Text(
                        'Indication : ${medicine.indication}',
                        style: const TextStyle(fontSize: 11, color: textColor),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Disclaimer
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF2F2),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: const Color(0xFFFFCACA)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.warning_rounded,
                          size: 15,
                          color: Color(0xFFB42318),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Important Medical Disclaimer',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB42318),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text(
                      'This information is provided for reference only '
                      'and is not medical advice. FDA label information '
                      'may be incomplete or differ between products. '
                      'Consult a licensed healthcare professional '
                      'before using or changing any medication.',
                      style: TextStyle(
                        fontSize: 9,
                        height: 1.5,
                        color: Color(0xFFB42318),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
