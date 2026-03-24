import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget HerfaServiceContainer(){
   return Container(
     height: 105,
     width: double.infinity,
     padding: EdgeInsets. symmetric(horizontal: 10,vertical: 5),
      decoration: BoxDecoration(
       color: Colors.white,
       borderRadius: BorderRadius.circular(15),
       boxShadow: [
         BoxShadow(
           color: Colors.black.withOpacity(0.05),
           blurRadius: 10,
           offset: Offset(0, 5),
         ),
       ],
     ),
     child: Column(
       mainAxisSize: MainAxisSize.min,
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         // السطر العلوي: العنوان والحالة
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text(
                   'Plumbing Services',
                   style: TextStyle(
                     fontSize: 16,
                     fontWeight: FontWeight.w600,
                     color: Colors.black87,
                   ),
                 ),

                 Text(
                   'Order ID : #485784',
                   style: TextStyle(
                     fontSize: 10,
                     color: Colors.grey[500],
                   ),
                 ),
               ],
             ),
             // زر "In Progress"
             Container(
               width: 72,height: 20,

               decoration: BoxDecoration(
                 color: Colors.orange[800], // لون برتقالي غامق
                 borderRadius: BorderRadius.circular(8),
               ),
               child: Center(
                 child: Text(
                   'In Progress',
                   style: TextStyle(
                     color: Colors.white,
                     fontSize: 8,
                     fontWeight: FontWeight.w500,
                   ),
                 ),
               ),
             ),
           ],
         ),
         SizedBox(height: 20),

          ClipRRect(
           borderRadius: BorderRadius.circular(10),
           child: LinearProgressIndicator(
             value: 0.42, // النسبة المئوية (42/100)
             backgroundColor: Colors.grey[200],
             valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D0D1A)), // لون داكن جداً كما في الصورة
             minHeight: 6,
           ),
         ),
         SizedBox(height: 10),

         // السطر السفلي: الأيقونة والنسبة
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             Row(
               children: [
                 Icon(Icons.track_changes, size: 18, color: Colors.black87),
                 SizedBox(width: 8),
                 Text(
                   'Progress',
                   style: TextStyle(
                     fontWeight: FontWeight.w600,
                     color: Colors.black87,
                   ),
                 ),
               ],
             ),
             RichText(
               text: TextSpan(
                 children: [
                   TextSpan(
                     text: '42 ',
                     style: TextStyle(color: Colors.grey[600], fontSize: 14),
                   ),
                   TextSpan(
                     text: '/ 100%',
                     style: TextStyle(
                       color: Colors.black,
                       fontWeight: FontWeight.bold,
                       fontSize: 14,
                     ),
                   ),
                 ],
               ),
             ),
           ],
         ),
       ],
     ),
   );
}