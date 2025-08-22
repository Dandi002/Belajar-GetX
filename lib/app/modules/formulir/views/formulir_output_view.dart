import 'package:belajar_getx/app/modules/formulir/controllers/formulir_controller.dart';
import 'package:belajar_getx/app/modules/formulir/views/formulir_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormulirOutputView extends StatelessWidget {
  FormulirOutputView({super.key});
  final FormulirController formulir = Get.find<FormulirController>();

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFFFFF8E1); // Warm cream
    const accentColor = Color(0xFFE0A96D);     // Warm beige
    const textColor = Color(0xFF4E342E);       // Warm dark brown

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Formulir Output'),
        centerTitle: true,
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            OutputBlock(label: "Nama", value: formulir.nameController.text),
            const SizedBox(height: 16),
            OutputBlock(label: "Kursus", value: formulir.SelectedCourses.value),
            const SizedBox(height: 16),
            OutputBlock(label: "Tanggal Lahir", value: formulir.formattedDate),
            const SizedBox(height: 16),
            OutputBlock(label: "Gender", value: formulir.gender.value),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  formulir.clearForm();
                  Get.off(() => const FormulirView());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                child: const Text('Kembali', style: TextStyle(fontSize: 16)),
              ),
            )
          ],
        )),
      ),
    );
  }
}

class OutputBlock extends StatelessWidget {
  final String label;
  final String value;

  const OutputBlock({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF4E342E);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: textColor,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
