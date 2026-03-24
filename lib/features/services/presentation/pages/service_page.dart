import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:admin_asser_side/core/utilis/constants/sizes.dart';
import 'package:admin_asser_side/features/services/presentation/pages/add_service_page.dart';
import 'package:admin_asser_side/features/services/presentation/widgets/custom_service.dart';
import 'package:flutter/material.dart';

import '../../../home/presentation/widgets/service_container.dart';

class ServicesListScreen extends StatelessWidget {
  const ServicesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.whiteColor,
      appBar: AppBar(automaticallyImplyLeading: false,
        backgroundColor: ColorManger.whiteColor,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Services',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),

      // --- وضع الزر هنا يضمن ثباته فوق الـ Bottom Nav Bar ---
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10), // المسافات حول الزر
        child: Column(
          mainAxisSize: MainAxisSize.min, // مهم جداً لجعل الارتفاع على قد المحتوى
          children: [
            SizedBox(
              width: double.infinity,
              height: 55, // ارتفاع الزر كما في الصورة
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AddNewServiceScreen(),));


                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F1021), // لون الخلفية الداكن
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.add, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Add Service",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Services List",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ColorManger.primaryColor),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "See All",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: ColorManger.greyMutedSecondaryColor),
                  ),
                ),
              ],
            ),
            spaceHeight(10),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.75, // ضبط النسبة لتجنب الـ Overflow
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return serviceUpdateContainer();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}