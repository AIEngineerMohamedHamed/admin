import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilis/constants/colors.dart';
import '../../../../core/widgets/appbar_content.dart';
import '../widgets/custom_container.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final List<Map<String, dynamic>> myData = [
    {
      "t": "Order ID #21454",
      "d": "Your order is on the way",
      "time": "2 min ago",
      "icon": Icons.credit_card, // أيقونة الدفع
      "color": Colors.green,      // يمكنك حتى تمييز كل أيقونة بلون
    },
    {
      "t": "Service Provider",
      "d": "Is your Plumber is arrived or not ?",
      "time": "5 min ago",
      "icon": Icons.chat_bubble_outline, // أيقونة الرسائل
      "color": Colors.blue,
    },{
      "t": "Order ID #21454",
      "d": "Your order is on the way",
      "time": " ",
      "icon": Icons.document_scanner, // أيقونة الرسائل
      "color": Colors.blue,
    },
    {
      "t": "Sara Jones",
      "d": "My Order Has not yes arrived",
      "time": "1 hour ago",
      "icon": Icons.cancel_outlined,    // أيقونة الإلغاء

    }, {
      "t": "Order ID #21454",
      "d": "Your order is on the way",
      "time": " ",
      "icon": Icons.person,    // أيقونة الإلغاء

    }, {
      "t": "Martin Smith",
      "d": "I’m on  the way",
      "time": " ",
      "icon": Icons.store_mall_directory,    // أيقونة الإلغاء

    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.whiteColor,
      appBar: appBarContent(
        context: context,
        title: "Notification",
        icon1: Icons.arrow_back_ios_outlined,
        icon2: Icons.settings, ontap: () {  },
      ),
      body: Padding(
        padding: const EdgeInsets. symmetric(vertical: 20, ),
        child: DefaultTabController(
          length: 3,
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start, // لجعل النص يبدأ من اليسار
            children: [
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1.0),
                  ),
                ),
                child: const TabBar(
                  labelColor: Color(0xFF0F172A),
                  unselectedLabelColor: Color(0xFF94A3B8),
                  labelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  indicatorColor: Color(0xFF0F172A),
                  indicatorWeight: 5,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorPadding: EdgeInsets.symmetric(
                    horizontal: 25,
                  ), // تم تصحيح الكود هنا
                  dividerColor: Colors.transparent,
                  tabs: [
                    Tab(text: "All"),
                    Tab(text: "Read"),
                    Tab(text: "Unread"),
                  ],
                ),
              ),

              // 2. النص الثابت تحت التاب بار
              const Padding(
                padding: EdgeInsets.only(left: 16, top: 20, bottom: 10),
                child: Text(
                  "Showing Results",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),

              Expanded(
                child: TabBarView(
                  children: [
                    ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16), // لإضافة مسافة من الجوانب
                      itemCount: myData.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = myData[index];

                        return customContainerNotification(
                          title: item["t"] ?? "Notification",
                          description: item["d"] ?? "",
                          time: item["time"] ?? "Just now",
                          icon: item["icon"] as IconData? ?? Icons.notifications,
                        );
                      },
                    ),
                    const Center(child: Text("Read Content")),
                    const Center(child: Text("Unread Content")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
