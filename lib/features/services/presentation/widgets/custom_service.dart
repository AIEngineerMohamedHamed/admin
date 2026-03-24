import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/utilis/constants/colors.dart';

Widget serviceUpdateContainer() {
  bool isExpanded = false;

  return StatefulBuilder(
    builder: (BuildContext context, StateSetter setState) {
      return Container(

         decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. قسم الصورة
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/person.jpg',
                    height: 100, // قللنا الارتفاع شوية لضمان المساحة
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const Positioned(
                    top: 8, left: 8,
                    child: Icon(Icons.favorite_border, color: Colors.white, size: 18),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: Color
                          (0xff1B1B1B).withOpacity(0.4),
                      ),
                      child: const Text(
                        "Total Orders : 16+", // From design
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. قسم النصوص والزر
            Expanded( // نستخدم Expanded لضمان توزيع باقي المساحة
              child: Padding(
                padding: const EdgeInsets.all(8.0), // قللنا الـ padding شوية
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, // يوزع العناصر بالعدل
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Electrician",
                          maxLines: 1,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Fix wiring, install lights, Repairing Short...",
                                maxLines: isExpanded ? 4 : 2, // حددنا عدد الأسطر عشان ميهربش
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10, color: Colors.black45),
                              ),
                              GestureDetector(
                                onTap: () => setState(() => isExpanded = !isExpanded),
                                child: Text(
                                  isExpanded ? "Less" : "Read More",
                                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // 3. الزر في الأسفل دائماً
                    SizedBox(
                      width: double.infinity,
                      height: 28,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManger.containersColor,
                          elevation: 0,
                          padding: EdgeInsets.zero, // لضمان عدم حدوث overflow داخل الزر
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Text(
                          "Update Service",
                          style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: ColorManger.primaryColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}