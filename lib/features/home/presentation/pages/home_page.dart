import 'package:admin_asser_side/core/utilis/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilis/constants/colors.dart';
import '../../../../core/utilis/constants/text_styles.dart';
import '../../../../core/widgets/custom_appbar.dart';
import '../../../notification/presentation/pages/notification_page.dart';
import '../widgets/herfa_service_container.dart';
import '../widgets/order_requests_container.dart';
import '../widgets/search_field.dart';
import '../widgets/service_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.whiteColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 30, right: 10, left: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: ColorManger.primaryColor,
                      radius: 35,
                      backgroundImage: const AssetImage(
                        "assets/images/person.jpg",
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Henry Cavil",
                          style: StyleManger.mutedSecondaryColorS12W600(),
                        ),
                        Row(
                          children: [
                            Text(
                              "Street, 2 santigo",
                              style: StyleManger.greySecondaryColorS12W400(),
                            ),
                            Icon(
                              Icons.location_on_sharp,
                              size: 16,
                              color: Color(0xffED0000),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    customCircleAvatar(iconData: Icons.help),
                    const SizedBox(width: 10),
                    customCircleAvatar(
                      iconData: Icons.notifications,
                      onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage(),));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
            
                searchField(controller: searchController),
            
                const SizedBox(height: 25),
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
                HerfaServiceContainer(),
                SizedBox(height: 10),
            
                HerfaServiceContainer(),
                SizedBox(height: 5),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Order Requests",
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
                spaceHeight(3),
                SizedBox(
                  height: 110, // Slightly taller than the container to avoid clipping shadows
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => orderRequestContainer(),
                    separatorBuilder: (context, index) => const SizedBox(width: 10),
                    itemCount: 5,
                  ),
                ),
                SizedBox(height: 5),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Services List",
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
                 GridView.builder(
                  shrinkWrap: true, // يجعله يأخذ مساحة العناصر فقط
                  physics: const NeverScrollableScrollPhysics(), // لمنع التعارض إذا كان داخل قائمة تمرير أخرى
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,          // عدد العناصر في السطر الواحد
                    crossAxisSpacing: 15,       // المسافة الأفقية بين العناصر
                    mainAxisSpacing: 15,        // المسافة الرأسية بين الصفوف
                    mainAxisExtent: 225,        // الارتفاع الفعلي للعنصر (ارتفاع الحاوية 212 + مساحة بسيطة للظل)
                  ),
                  itemCount: 5,
                  itemBuilder: (context, index) => serviceContainer(),
                )          ],
            ),
          ),
        ),
      ),
    );
  }
}
