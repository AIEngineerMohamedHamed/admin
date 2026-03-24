import 'package:admin_asser_side/features/auth/presentation/login_page.dart';
import 'package:admin_asser_side/features/home/presentation/pages/main_page.dart';
import 'package:flutter/foundation.dart'; // نحتاجها لـ kReleaseMode
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/chat/presentation/pages/chat_page.dart';
import 'features/documents_invoices/presentation/pages/documentation_invoices_page.dart';
import 'features/notification/presentation/pages/notification_page.dart';
import 'features/orders/presentation/pages/order_request_page.dart';
import 'features/orders/presentation/pages/orders_list.dart';
import 'features/orders/presentation/pages/service_details_page.dart';
import 'features/profile/Wallet_profile_page.dart';
import 'features/profile/profile_page.dart';
import 'features/profile/update_profile_page.dart';
import 'features/reviews/presentation/pages/review_page.dart';
import 'features/services/presentation/pages/add_service_page.dart';
import 'features/services/presentation/pages/service_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();



  runApp(
    DevicePreview(
      enabled: true, // يعمل فقط في وضع التطوير وليس عند رفع التطبيق
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,

          debugShowCheckedModeBanner: false,
          home: LoginPage(),
        );
      },
    );
  }
}