import 'package:belajar_getx/app/modules/formulir/views/formulir_output_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/formulir_controller.dart';

class FormulirView extends GetView<FormulirController> {
  const FormulirView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Warm minimalist color palette
    const backgroundColor = Color(0xFFFFF8E1); // soft warm cream
    const accentColor = Color(0xFFE0A96D);     // warm beige / light brown
    const textColor = Color(0xFF4E342E);       // dark warm brown

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: accentColor, width: 1),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Formulir'),
        centerTitle: true,
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: ListView(
          children: [
            // Name input
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                labelText: "Nama",
                labelStyle: const TextStyle(color: textColor),
                border: border,
                enabledBorder: border,
                focusedBorder: border,
                fillColor: Colors.white,
                filled: true,
              ),
              style: const TextStyle(color: textColor),
            ),
            const SizedBox(height: 16),

            // Course dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Pilih Kursus',
                labelStyle: const TextStyle(color: textColor),
                border: border,
                enabledBorder: border,
                focusedBorder: border,
                fillColor: Colors.white,
                filled: true,
              ),
              dropdownColor: Colors.white,
              style: const TextStyle(color: textColor),
              items: controller.courses.map((course) {
                return DropdownMenuItem(
                  value: course,
                  child: Text(course),
                );
              }).toList(),
              onChanged: (value) => controller.SelectedCourses.value = value!,
            ),
            const SizedBox(height: 16),

            // Gender radio
            Obx(() => Column(
              children: [
                RadioListTile(
                  title: const Text('Laki-laki', style: TextStyle(color: textColor)),
                  value: "Laki Laki",
                  groupValue: controller.gender.value,
                  activeColor: accentColor,
                  onChanged: (value) => controller.gender.value = value!,
                  visualDensity: VisualDensity.compact,
                ),
                RadioListTile(
                  title: const Text('Perempuan', style: TextStyle(color: textColor)),
                  value: "Perempuan",
                  groupValue: controller.gender.value,
                  activeColor: accentColor,
                  onChanged: (value) => controller.gender.value = value!,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            )),
            const SizedBox(height: 16),

            // Birthdate picker
            Obx(() => TextField(
              readOnly: true,
              controller: TextEditingController(text: controller.formattedDate),
              onTap: controller.pickDate,
              decoration: InputDecoration(
                labelText: 'Tanggal Lahir',
                labelStyle: const TextStyle(color: textColor),
                border: border,
                enabledBorder: border,
                focusedBorder: border,
                fillColor: Colors.white,
                filled: true,
              ),
              style: const TextStyle(color: textColor),
            )),
            const SizedBox(height: 24),

            // Submit button
            ElevatedButton(
              onPressed: () => Get.to(() => FormulirOutputView()),
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
                elevation: 0,
              ),
              child: const Text('Submit', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
