import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utilis/constants/colors.dart';
import '../utilis/constants/text_styles.dart';

PreferredSizeWidget customAppBar({
  required String title,
  VoidCallback? onBack,
  VoidCallback? onAction,
}) {
  return AppBar(
    elevation: 0,
    backgroundColor: ColorManger.whiteColor,
    centerTitle: true,

    leadingWidth: 48,
    leading: SizedBox(
      width: 48,
      height: 48,
      child: customCircleAvatar(
        iconData: Icons.arrow_back_ios_new,
        onTap: onBack,
      ),
    ),

    title: Text(title, style: StyleManger.textGrayS14W600()),

    actions: [
      SizedBox(
        width: 48,
        height: 48,
        child: customCircleAvatar(
          iconData: Icons.tune,
          onTap: onAction,
        ),
      ),
      const SizedBox(width: 8),
    ],
  );
}
Widget customCircleAvatar({
  required IconData iconData,
  VoidCallback? onTap,
}) {
  return Center(
    child: GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 17,
        backgroundColor: ColorManger.containersColor,
        child: Icon(
          iconData,
          color: ColorManger.primaryColor,
          size: 16,
        ),
      ),
    ),
  );
}
