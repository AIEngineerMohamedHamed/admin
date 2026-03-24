import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:admin_asser_side/features/invoice/presentation/pages/pic_display_page.dart';
import 'package:flutter/material.dart';

// ملاحظة: قمت باستبدال ColorManger بقيم الألوان المباشرة ليعمل الكود لديك فوراً،
// يمكنك إعادة استخدام ColorManger.primaryColor بسهولة.

class InvoiceScreen extends StatefulWidget {
  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  // 1. متغير للتحكم في وضع التعديل
  bool isEditing = false;

  // 2. قائمة البيانات المخزنة (Map) لسهولة التعديل
  Map<String, double> items = {
    'Service Charges': 120.0,
    'Materials Used': 200.0,
    'Pipes Used': 80.0,
    'Sealant & Tape Used': 50.0,
    'Tap Replacement': 30.0,
    'Additional Charge': 10.0,
    'Taxes & More': 20.0,
  };

  // 3. دالة لحساب المجموع الكلي (Grand Total) تلقائياً
  double get grandTotal => items.values.fold(0, (sum, item) => sum + item);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage('assets/images/person.jpg'),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Benjamin',
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                Text(
                  'Active now',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        actions: const [
          Icon(Icons.phone, color: Colors.black),
          Icon(Icons.more_vert, color: Colors.black),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildStatusCard(),
                  const SizedBox(height: 20),
                  _buildDetailsCard(),
                ],
              ),
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Invoice Status',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              Container(
                height: 24,
                width: 93,
                decoration: BoxDecoration(
                  color: const Color(0xffE4FFCE),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'Sent',
                    style: TextStyle(
                      color: Color(0xff5CBF0C),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    'Total Amount: ',
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 10),
                  ),
                  Text(
                    '\$${items['Service Charges']}', // مثال لعرض قيمة واحدة
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ],
              ),
              const Text(
                '03:15 pm',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageToolbar(), // يحتوي على زر التعديل
          const Text('Details', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildCouponCard(),
          const SizedBox(height: 15),

          // عرض الصفوف بناءً على البيانات في الـ Map
          ...items.entries.map((entry) => _buildDetailRow(entry.key, entry.value)).toList(),

          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Grand Total',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xff4F4F4F)),
              ),
              Text(
                '\$$grandTotal', // يتحدث تلقائياً
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xff4F4F4F)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCouponCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color:ColorManger.containersColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
            Icon(Icons.local_offer, size: 18, color:ColorManger.primaryColor),
          const SizedBox(width: 10),
            Text('Coupon Applied', style: TextStyle(color:ColorManger.primaryColor)),
          const Spacer(),
            Text(
            'Remove',
            style: TextStyle(color:ColorManger.primaryColor, fontWeight: FontWeight.w400, fontSize: 12),
          ),
        ],
      ),
    );
  }

   Widget _buildDetailRow(String title, double price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[600])),
          isEditing
              ? SizedBox(
            width: 80,
            height: 30,
            child: TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 5),
                isDense: true,
                border: OutlineInputBorder(),
              ),
              controller: TextEditingController(text: price.toString())..selection = TextSelection.fromPosition(TextPosition(offset: price.toString().length)),
              onChanged: (newValue) {
                // تحديث القيمة في الـ Map فوراً
                items[title] = double.tryParse(newValue) ?? 0.0;
                setState(() {}); // إعادة بناء الشاشة لتحديث المجموع
              },
            ),
          )
              : Text('\$$price', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildImageToolbar() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        children: [
          Icon(Icons.close, color: Colors.grey[700]),
          const Spacer(),
          _toolbarIcon(Icons.picture_in_picture_alt_outlined),
          _toolbarIcon(Icons.crop),
          _toolbarIcon(Icons.sticky_note_2_outlined),
          _toolbarIcon(Icons.title),
          // زر القلم (التعديل)
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              color: isEditing ? Colors.green : Colors.grey[700],
            ),
            onPressed: () {
              setState(() {
                isEditing = !isEditing; // تبديل وضع التعديل
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _toolbarIcon(IconData icon) {
    return IconButton(
      icon: Icon(icon, color: Colors.grey[700], size: 20),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ImageEditorScreen(),));
      },
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: ColorManger.containersColor, // اللون الأخضر من الـ Container الخارجي
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.20),
                blurRadius: 2,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Write your message',
              hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              suffixIcon: Icon(Icons.send, color: Colors.black, size: 20),
            ),
          ),
        ),
      ),
    );
  }
}