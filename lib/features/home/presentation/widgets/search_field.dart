import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utilis/constants/colors.dart';

Widget searchField({
  required TextEditingController controller,
  VoidCallback? onFilterTap,
}) {
  return Container(
    width: double.infinity, // ياخد عرض الشاشة
    height: 45.h, // Responsive height
    padding: EdgeInsets.symmetric(horizontal: 12.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.r),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF453D51).withOpacity(0.15),
          blurRadius: 3.r,
          offset: const Offset(0, 0),
        ),
      ],
    ),
    child: Row(
      children: [
        /// 🔍 Search Icon
        Icon(Icons.search, size: 20.sp, color: ColorManger.primaryColor),

        SizedBox(width: 8.w),

        /// 📝 TextField
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Search Services',
              hintStyle: TextStyle(
                fontSize: 13.sp,
                color: ColorManger.mutedColor,
              ),
              border: InputBorder.none,
              isDense: true,
            ),
            style: TextStyle(fontSize: 14.sp),
          ),
        ),

        /// Divider
        Container(
          height: 20.h,
          width: 1.w,
          color: ColorManger.iconsColor.withOpacity(0.3),
        ),

        SizedBox(width: 8.w),

        /// 🎛 Filter Icon
        GestureDetector(
          onTap: onFilterTap,
          child: Icon(
            Icons.tune,
            size: 20.sp,
            color: ColorManger.primaryColor,
          ),
        ),
      ],
    ),
  );
}