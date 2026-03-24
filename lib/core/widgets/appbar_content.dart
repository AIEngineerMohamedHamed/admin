 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utilis/constants/colors.dart';
import 'custom_circle_buttons.dart';

PreferredSizeWidget appBarContent(
    {
      required String title,
      required IconData icon1,
      required IconData icon2,
      required BuildContext context,
      required VoidCallback ontap
    }){
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    leading: Padding(
      padding: const EdgeInsets.all(10),
      child: customCircleButton(icon: icon1, ontap: () {
        Navigator.pop(context);
      }),
    ),
    title: Text(title, style:   TextStyle(color: ColorManger.primaryColor, fontSize: 14,fontWeight: FontWeight.w600)),
    centerTitle: true,
    actions: [
      Padding(
        padding: const EdgeInsets.all(10),
        child: customCircleButton(icon: icon2, ontap:  ontap),
      ),
    ],
  );
}