import 'package:admin_asser_side/features/orders/presentation/pages/orders_list.dart';
import 'package:admin_asser_side/features/services/presentation/pages/service_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../../../../test.dart';

import '../../../profile/profile_page.dart';
import '../widgets/main_nav_bar.dart';
import 'home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final pages = [
    const HomePage(),
    ServicesListScreen(),
    const OrdersListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: MainNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
