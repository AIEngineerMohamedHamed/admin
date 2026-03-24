import 'package:admin_asser_side/core/widgets/appbar_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilis/constants/colors.dart';

class DocumentationInvoicesPage extends StatefulWidget {
  const DocumentationInvoicesPage({super.key});

  @override
  State<DocumentationInvoicesPage> createState() =>
      _DocumentationInvoicesPageState();
}

class _DocumentationInvoicesPageState extends State<DocumentationInvoicesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBarContent(
        title: "Documents/ invoices",
        icon1: Icons.arrow_back_ios_outlined,
        icon2: Icons.short_text,
        context: context,
        ontap: () {},
      ),
      body: Padding(
        padding: const EdgeInsets. symmetric(horizontal: 15,vertical: 20),
        child: SingleChildScrollView(
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Running Orders",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorManger.primaryColor,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "See All",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: ColorManger.greyMutedSecondaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),
            _buildOrderCard("Pending", const Color(0xFFFFF7E6), Colors.orange),
            SizedBox(height: 5,),



          ],),
        ),
      ),
    );
  }
  Widget _buildOrderCard(String status, Color bgColor, Color textColor) {
    return Container(
       width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15, left: 10, right: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF), // لون الخلفية #FFFFFF
        borderRadius: BorderRadius.circular(10), // الـ Radius من التصميم 10px
        boxShadow: [
          BoxShadow(
             color: const Color(0xFF000000).withOpacity(0.04), // شفافية 6%
            blurRadius: 100, // الـ Blur 100
            spreadRadius: 0,
            offset: const Offset(0, 0), // الـ X والـ Y هما 0
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  'assets/images/person.jpg',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Plumbing Services Doc",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: Color(0xFF1D1D1D),
                      ),
                    ),
                    const SizedBox(height: 10),
                    RichText(
                      text:   TextSpan(
                        style: TextStyle(fontSize: 8, color: Color(0xffB7B7B7),fontWeight: FontWeight.w400),
                        children: [
                          TextSpan(text: "Uploaded on "),
                          TextSpan(
                            text: "26 / 06 / 2025",
                            style: TextStyle(
                              color: Color(0xFF0E91F1),
                              fontWeight: FontWeight.w600,
                              fontSize: 8
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                   Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Color(0xffFFF6E8),
                      borderRadius: BorderRadius.circular(5), // تماشياً مع الـ Radius الصغير في التصميم
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: Color(0xffEF9B1E),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                    Text(
                    "03:00 pm",
                    style: TextStyle(fontSize: 10, color: ColorManger.primaryColor),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
           SizedBox(
            width: double.infinity,
            height: 44, // ارتفاع قياسي مريح للضغط
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManger.containersColor, // مثال لـ containersColor

                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20), // متناسق مع الحاوية الكبرى
                ),
              ),
              child:   Text(
                "Upload ",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,color: ColorManger.primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
