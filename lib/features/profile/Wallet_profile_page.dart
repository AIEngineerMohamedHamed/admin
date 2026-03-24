import 'package:admin_asser_side/core/widgets/appbar_content.dart';
import 'package:admin_asser_side/features/reviews/presentation/pages/review_page.dart';
import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // خلفية رمادية فاتحة جداً
      appBar: appBarContent(
        title: "Profile",
        icon1: Icons.arrow_back_ios_outlined,
        icon2: Icons.short_text,
        context: context,
        ontap: () {
          Navigator.push(context, MaterialPageRoute(builder:  (context) => ReviewsScreen(),));
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Wallet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // --- بطاقات الرصيد ---
            Row(
              children: [
                _buildBalanceCard(
                  title: 'Total Earning',
                  amount: '\$1500',
                  color: const Color(0xFF0D0D1B), // لون داكن
                  textColor: Colors.white,
                  icon: Icons.account_balance_wallet,
                ),
                const SizedBox(width: 15),
                _buildBalanceCard(
                  title: 'Total Withdrawal',
                  amount: '\$400',
                  color: const Color(0xFFE8EAF6), // لون بنفسجي فاتح
                  textColor: Colors.black,
                  icon: Icons.monetization_on,
                ),
              ],
            ),

            const SizedBox(height: 25),
            const Text(
              'Recent Transaction',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // --- قائمة العمليات ---
            _buildTransactionItem(
              'Payment From Order',
              '\$200',
              'Completed',
              '03 : 30pm',
              isPayment: true,
            ),
            _buildTransactionItem(
              'Payment From Order',
              '\$200',
              'Completed',
              '03 : 30pm',
              isPayment: true,
            ),
            _buildTransactionItem(
              'Withdrawal Amount',
              '\$200',
              'Completed',
              '03 : 30pm',
              isPayment: false,
            ),
            _buildTransactionItem(
              'Withdrawal Amount',
              '\$200',
              'Completed',
              '03 : 30pm',
              isPayment: false,
            ),
            _buildTransactionItem(
              'Payment From Order',
              '\$200',
              'Completed',
              '03 : 30pm',
              isPayment: true,
            ),
          ],
        ),
      ),
    );
  }

  // مكوّن بطاقة الرصيد
  Widget _buildBalanceCard({
    required String title,
    required String amount,
    required Color color,
    required Color textColor,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: textColor.withOpacity(0.2),
              child: Icon(icon, color: textColor),
            ),
            const SizedBox(height: 10),
            Text(
              amount,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // مكوّن عنصر العملية (Transaction)
  Widget _buildTransactionItem(
      String title,
      String amount,
      String status,
      String time, {
        required bool isPayment,
      }) {
    return Container(
      // الطول والعرض بناءً على ملف التصميم
      width: 350,
      height: 68,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12), // تنسيق داخلي ليتناسب مع الارتفاع الصغير
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF), // اللون الأبيض #FFFFFF
        borderRadius: BorderRadius.circular(10), // الـ Radius من ملف التصميم (10px)
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.06), // الظل بنسبة 6%
            blurRadius: 100, // الـ Blur الموضح في الصورة
            spreadRadius: 0,
            offset: const Offset(0, 0), // الظل X=0, Y=0
          ),
        ],
      ),
      child: Row(
        children: [
          // الصورة الدائرية للعملية
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(isPayment
                    ? 'assets/images/person.jpg'
                    : 'assets/images/person.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // لتوسيط النصوص رأسياً
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13, // تصغير الحجم قليلاً ليناسب ارتفاع 68px
                    color: Color(0xFF1D1D1D),
                  ),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                    children: [
                      const TextSpan(text: 'Amount: '),
                      TextSpan(
                        text: amount,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // علامة الحالة (Completed)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Color(0xFF4CAF50),
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              // الوقت
              Row(
                children: [
                  const Icon(Icons.access_time, size: 10, color: Colors.grey),
                  const SizedBox(width: 3),
                  Text(
                    time,
                    style: const TextStyle(color: Colors.grey, fontSize: 9),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
