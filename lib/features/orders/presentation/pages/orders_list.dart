import 'package:admin_asser_side/core/utilis/constants/colors.dart';
 import 'package:flutter/material.dart';

import 'order_request_page.dart';

class OrdersListScreen extends StatelessWidget {
  const OrdersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F9F9),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            "Orders List",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          centerTitle: false,
          backgroundColor: Colors.white,
          elevation: 0,
          bottom: TabBar(
            isScrollable: false, // يضمن توزيع التابات بالتساوي على كامل عرض الشاشة
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.tab, // الخط يمتد لعرض التاب بالكامل
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            labelPadding: EdgeInsets.zero,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            tabs: const [
              Tab(text: "All"),
              Tab(text: "Incoming"),
              Tab(text: "Outgoing"),
              Tab(text: "Completed"),
            ],
          ),
        ),
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Showing Results",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ),
             Expanded(
              child: TabBarView(
                children: [
                  _buildOrdersList("All"),
                  _buildOrdersList("Incoming"),
                  _buildOrdersList("Outgoing"),
                  _buildOrdersList("Completed"),
                ],
              ),
            ),
            _buildLoadMoreButton(() {
              Navigator.push(context, MaterialPageRoute(builder:  (context) => RequestScreen(),));
            },),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(String filter) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        if (filter == "All" || filter == "Incoming")
          _buildOrderCard("Incoming", const Color(0xFFFFF7E6), Colors.orange),
        if (filter == "All" || filter == "Completed")
          _buildOrderCard("Completed", const Color(0xFFE6F7E6), Colors.green),
        if (filter == "All" || filter == "Outgoing")
          _buildOrderCard("Outgoing", const Color(0xFFFFE6E6), Colors.red),
        // أضفت عناصر إضافية لتجربة التمرير
        if (filter == "All")
          _buildOrderCard("Completed", const Color(0xFFE6F7E6), Colors.green),
      ],
    );
  }

  Widget _buildOrderCard(String status, Color bgColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.network(
                  'https://picsum.photos/100', // صورة عشوائية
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
                      "Plumbing Services",
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                    const SizedBox(height:10),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                        children: [
                          TextSpan(text: "Order by: "),

                          TextSpan(
                            text: "Martin Smith",
                            style: TextStyle(color: Color(0xff28B915), fontWeight: FontWeight.bold),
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
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "03:00 pm",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:  ColorManger.containersColor,

                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child:   Text("View Detail", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,color: ColorManger.primaryColor)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadMoreButton(VoidCallback ontap) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
          color: Colors.white, // خلفية بيضاء للزر ليفصل عن القائمة القابلة للتمرير
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))
          ]
      ),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: ontap,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F1021),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          child: const Text("Load More", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}