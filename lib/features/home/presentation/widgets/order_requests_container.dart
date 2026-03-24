import 'dart:ui';

import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:flutter/material.dart';

Widget orderRequestContainer(){
  return Container(
    width: 313,
    height: 105,
      padding: EdgeInsets. symmetric(horizontal: 10,vertical: 5),
   decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage('assets/images/person.jpg'), // استبدلها برابط صورتك
          ),
          SizedBox(width: 12),
          // البيانات النصية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Alec Benjamin',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    // الوقت والأيقونة
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 10, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          '03 : 00 Ago',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  'Leakage in Kitchen Pipe lines',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 16),
                // زر القبول (Accept Button)
                SizedBox(
                  height: 35,
                  width:double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEBEBFF), // لون بنفسجي فاتح جداً
                      foregroundColor: Colors.black, // لون النص
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),

                    ),
                    child: Center(
                      child: Text(

                        'Accept',
                        style: TextStyle(
                          color: ColorManger.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  ));
}