import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class AddNewServiceScreen extends StatelessWidget {
  const AddNewServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Add New Service",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: false, // عشان تكون زي الصورة بالضبط
        backgroundColor: Colors.white,
        elevation: 0,
 automaticallyImplyLeading: false,      ),

      // نضع الأزرار هنا لتكون ثابتة في الأسفل ولا تسبب Error مع السكرول
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min, // مهم جداً
          children: [
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F1021),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0,
                ),
                child: const Text("Save & Add", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0F0FF),
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("Cancel", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Select Category"),
            _buildDropdownField("Electrician"),

            const SizedBox(height: 15),

            _buildLabel("Service Name"),
            _buildTextField("Electrician"),

            const SizedBox(height: 15),

            _buildLabel("Description"),
            _buildTextField(
              "Sample text sample text sample text...",
              maxLines: 4,
            ),

            const SizedBox(height: 15),

            _buildLabel("Category"),
            Container(
              width: double.infinity, // لضمان أخذ المساحة كاملة
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8, // مسافة لو الأسطر نزلت تحت بعضها
                children: [
                  _buildTag("Fixing"),
                  _buildTag("Repairing"),
                  _buildTag("Replacing"),
                ],
              ),
            ),

            const SizedBox(height: 15),

            _buildLabel("Upload Image"),
            DottedBorder(
              color: Colors.black26,
              strokeWidth: 1,
              dashPattern: const [6, 3],
              borderType: BorderType.RRect,
              radius: const Radius.circular(15),
              child: Container(
                width: double.infinity,
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.cloud_upload_outlined, size: 35, color: Colors.black45),
                    const SizedBox(height: 10),
                    const Text("Upload Image", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30), // مسافة أمان قبل الأزرار
          ],
        ),
      ),
    );
  }

  // الـ Build Helpers اللي استخدمتها في الكود (نفس اللي معاك مع تحسينات بسيطة)
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87),
      ),
    );
  }

  Widget _buildTextField(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
        contentPadding: const EdgeInsets.all(16),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0F1021)),
        ),
      ),
    );
  }

  Widget _buildDropdownField(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: [value].map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item, style: const TextStyle(fontSize: 13)));
          }).toList(),
          onChanged: (_) {},
        ),
      ),
    );
  }

  Widget _buildTag(String label) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
      backgroundColor: const Color(0xFFEBEBFF),
      deleteIcon: const Icon(Icons.close, size: 14),
      onDeleted: () {},
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
    );
  }
}