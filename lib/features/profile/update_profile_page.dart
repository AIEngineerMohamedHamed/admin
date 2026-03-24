import 'package:admin_asser_side/features/profile/Wallet_profile_page.dart';
import 'package:flutter/material.dart';

import '../../core/utilis/constants/colors.dart';
import '../../core/utilis/constants/text_styles.dart';
import '../../core/widgets/primary_button.dart';

class EditUserProfileScreen extends StatefulWidget {
  const EditUserProfileScreen({super.key});

  @override
  State<EditUserProfileScreen> createState() => _EditUserProfileScreenState();
}

class _EditUserProfileScreenState extends State<EditUserProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white, // لون خلفية الإطار
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.black, // لون الإطار الأسود
                          width: 3, // سمك الإطار
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage('assets/images/person.jpg'),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Henry Cavil',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Hnerycavil77@gmail.com',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

              ],
            ),
            const SizedBox(height: 40),
            buildInputField(
              label: 'Name',
              hint: 'George Conway',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 20),
            buildInputField(
              label: 'Phone Number',
              hint: '+1(917)1232354',
              isPhone: true,
            ),
            const SizedBox(height: 20),
            buildInputField(
              label: 'Address',
              hint: 'Downtown street 67 Near Maze Bank',
              icon: Icons.location_on_outlined,
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                 Expanded( // أضفنا Expanded هنا
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // لمحاذاة النص لليسار/اليمين
                    mainAxisSize: MainAxisSize.min, // لجعل العمود يأخذ أقل مساحة رأسية
                    children: [
                      const Text(
                        "City",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height:5,),

                      _buildTextField(hint: 'City'),
                    ],
                  ),
                ),

                const SizedBox(width: 10), // مسافة بين العمودين

                // العمود الثاني: الجنس
                Expanded( // وأضفنا Expanded هنا أيضاً
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Gender",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height:5,),
                      _buildDropdownField(
                        value: null, // تأكد أن القيمة مطابقة لأحد العناصر في القائمة
                        items: ['Male', 'Female'],
                        onChanged: (String? value) {},
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // هام جداً لكي لا يأخذ العمود كامل الشاشة
          children: [
            primaryButton(
              textStyle: StyleManger.whiteS14W600(),
              context: context,
              text: "update profile",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => WalletScreen(),));
              },
              color: ColorManger.primaryColor,
            ),
            const SizedBox(height: 12),
            primaryButton(
              textStyle: StyleManger.primaryS14W600(),
              context: context,
              text: "cancel",
              onTap: () {},
              color: ColorManger.containersColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInputField({
    required String label,
    required String hint,
    IconData? icon,
    bool isPhone = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: isPhone
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('🇦🇪', style: TextStyle(fontSize: 20)),
                      ),
                      Icon(Icons.keyboard_arrow_down, size: 18),
                      SizedBox(width: 8),
                    ],
                  )
                : Icon(icon, color: Colors.black),

            // الحالة العادية (غير مضغوط)
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),

            // الحالة عند الضغط (Focus) 🟢
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: ColorManger.primaryColor,
                width: 2,
              ), // هنا اللون الأخضر
            ),

            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      icon: Icon(Icons.keyboard_arrow_down),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint}) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }
}
