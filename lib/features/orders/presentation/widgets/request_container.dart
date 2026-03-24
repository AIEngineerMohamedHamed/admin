import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../pages/service_details_page.dart';

Widget requestContainer() {
  bool isExpanded = false; // حالة التمدد

  return StatefulBuilder(
    builder: (BuildContext context, StateSetter setState) {
      return Container(
        width: double.infinity,

        constraints: const BoxConstraints(minHeight: 143),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 100,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min, // لجعل الحاوية تأخذ حجم محتواها
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage('https://picsum.photos/200'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Plumbing Services",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 2),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                          children: [
                            TextSpan(text: "Order by "),
                            TextSpan(
                              text: "Martin Smith",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.access_time, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      "03 : 00 PM",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              "Detail",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 2),

             AnimatedSize(
              duration: const Duration(milliseconds: 300),
              child: RichText(
                 maxLines: isExpanded ? null : 2,
                overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                text: TextSpan(
                  style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.4),
                  children: [
                    const TextSpan(
                      text: "My kitchen tap is running with continuous water and there is leakage in drainage pipe also and plz come and fix ....",
                    ),
                    TextSpan(
                      text: isExpanded ? " Show Less" : " Read More",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black, // اللون الأسود كما في الصورة
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          setState(() {
                            isExpanded = !isExpanded;
                          });
                        },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
             Row(
              children: [
                Expanded(
                  child: _buildButton("View Detail", const Color(0xFFEBEBFF), const Color(0xFF5D5FEF),() {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ServiceDetailsScreen(),));
                  },),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildButton("Accept Request", const Color(0xFFEBEBFF), Colors.black,() {

                  },),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildButton(String label, Color bgColor, Color textColor,VoidCallback ontap) {
  return SizedBox(
    height: 32,
    child: ElevatedButton(
      onPressed:ontap,
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManger.containersColor,

        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: EdgeInsets.zero,
      ),
      child: Text(
        label,
        style:   TextStyle(fontSize: 11, fontWeight: FontWeight.bold,color: ColorManger.primaryColor),
      ),
    ),
  );
}