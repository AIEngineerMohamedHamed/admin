import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:admin_asser_side/features/chat/presentation/pages/chat_page.dart';
import 'package:flutter/material.dart';

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 400,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/images/electric.jpg',
                      ), // استبدلها بصورتك
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // زر الرجوع والإعدادات
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_back_ios_new, size: 18),
                  ),
                ),
                Positioned(
                  top: 50,
                  right: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.tune, size: 18),
                  ),
                ),
                // معرض الصور الصغير
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        4,
                        (index) => _buildSmallImageItem(),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Container(
              transform: Matrix4.translationValues(0, -20, 0),
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderSection(),
                  const SizedBox(height: 20),
                  const Text(
                    "Description",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
                  ),
                  const Text(
                    "samplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesamplesample",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Customer Info",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
                  ),
                  _buildCustomerCard(),
                  const SizedBox(height: 20),
                Container(
                  // المقاسات بناءً على الصورة الثانية
                  width: 350,
                  height: 110, // تم زيادة الارتفاع قليلاً لاستيعاب النصوص السفلية (Hours/Seconds)
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10), // Radius: 10px
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06), // Opacity 6%
                        blurRadius: 100, // Blur: 100
                        spreadRadius: 0, // Spread: 0
                        offset: const Offset(0, 0), // X: 0, Y: 0
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Times Left",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF333333),
                            ),
                          ),
                          // قسم العداد (Timer Boxes)
                          Row(
                            children: [
                              _buildTimeGroup("3", "0", "Hours"),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 4),
                                child: Text(":", style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              _buildTimeGroup("2", "0", "Seconds"),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // شريط التقدم (Progress Bar)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: 0.7, // نسبة الوقت المنقضي
                          minHeight: 12,
                          backgroundColor: const Color(0xFFF5F5F5), // الجزء الرمادي الفاتح
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0F1021)), // الجزء الأسود
                        ),
                      ),
                    ],
                  ),
                ),
                  const SizedBox(height: 30),

                   ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder:  (context) => FinalChatApp(),));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D0D1B),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Accept",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F0FF),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Reject",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ويدجت عنوان الطلب
  Widget _buildHeaderSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Plumbing Services",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Text(
                  "Order ID ",
                  style: TextStyle(
                    color: Color(0xffB7B7B7),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "  #54421",
                  style: TextStyle(
                    color: ColorManger.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              "03 : 00pm",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.date_range,
                  color: ColorManger.primaryColor,
                  size: 12,
                ),
                const Text(
                  "15 / 06 / 2025",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/images/person.jpg'),
              ),
              const SizedBox(width: 12),
                Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Martin Smith",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "User",
                      style: TextStyle(fontSize: 12, color: ColorManger.primaryColor),
                    ),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 16, color:Color(0xffB9B9B9)),
                        SizedBox(width: 5,),
                        Text("+1 (917) 1245374", style: TextStyle(fontSize: 12,color:Color(0xffB9B9B9)), ),
                      ],
                    ),
                  ],
                ),
              ),
              const Text(
                "\$120",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),

            Row(
            children: [



              Spacer(),
              Icon(Icons.location_on, size: 16, color: ColorManger.primaryColor),
              SizedBox(width: 5),
              Text("Downtown Street", style: TextStyle(fontSize: 12,color:Color(0xffB9B9B9))),
            ],
          ),
          const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                // منطق التواصل هنا
              },
              child: Container(
                width: double.infinity, // ليتمدد بعرض المساحة المتاحة
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF6FF), // لون الخلفية
                  borderRadius: BorderRadius.circular(20), // حواف دائرية
                 ),
                child: const Center(
                  child: Text(
                    "Contact Customer",
                    style: TextStyle(
                      color: Color(0xFF0D91F1), // لون النص
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            )

        ],
      ),
    );
  }
  Widget _buildTimeGroup(String digit1, String digit2, String label) {
    return Column(
      children: [
        Row(
          children: [
            _buildNumberBox(digit1),
            const SizedBox(width: 4),
            _buildNumberBox(digit2),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: Colors.grey),
        ),
      ],
    );
  }
  Widget _buildNumberBox(String text) {
    return Container(
      width: 22,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0FF), // اللون البنفسجي الباهت جداً كما في الصورة
        borderRadius: BorderRadius.circular(5),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildSmallImageItem() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white, width: 2),
        image: const DecorationImage(
          image: AssetImage('assets/images/person.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
