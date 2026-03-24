import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilis/constants/colors.dart';
import '../../../../core/utilis/constants/text_styles.dart';

class MainNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MainNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

      return Container(
        decoration: BoxDecoration(
          color: ColorManger.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08), // شادو خفيف
              blurRadius: 6, // نعومة الشادو
              offset: const Offset(0, -2), // 👈 من فوق
            ),
          ],
        ),
        child: BottomNavigationBar(
          selectedItemColor: ColorManger.primaryColor,
          unselectedItemColor: ColorManger.iconsColor,
          selectedLabelStyle: StyleManger.primaryS12W700(),
          unselectedLabelStyle: StyleManger.iconColorS12W600(),
          type: BottomNavigationBarType.fixed,

          backgroundColor: Colors.transparent,
          elevation: 0,

          currentIndex: currentIndex,
          onTap: onTap,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'Services',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.miscellaneous_services),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_rounded),
              label: 'Profile',
            ),
          ],
        ),
      );
    }

  }
