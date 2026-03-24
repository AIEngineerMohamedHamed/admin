// import 'package:admin_asser_side/features/profile/profile_page.dart';
// import 'package:flutter/material.dart';
//
// class ProviderListScreen extends StatelessWidget {
//   const ProviderListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//      return DefaultTabController(
//       length: 4,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFFBFBFB),
//         appBar: AppBar(centerTitle: false,
//           backgroundColor: Colors.white,
//           elevation: 0,
//           title: const Text('Provider',
//               style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
//           ),
//           bottom: TabBar(
//             isScrollable: true,
//             tabAlignment: TabAlignment.start, // يبدأ من اليسار
//             labelPadding: const EdgeInsets.symmetric(horizontal: 20), // يتحكم في المسافة بين التابات بالتساوي
//             padding: const EdgeInsets.symmetric(horizontal: 16), // البادينج الخارجي ليحاذي العنوان وآخر الكروت
//
//             labelColor: Colors.black,
//             unselectedLabelColor: Colors.grey,
//             indicatorColor: const Color(0xFF1A1A2E),
//             indicatorWeight: 3,
//             indicatorSize: TabBarIndicatorSize.label, // الخط تحت الكلمة فقط
//
//             tabs: const [
//               Tab(text: "All"),
//               Tab(text: "Electrician"),
//               Tab(text: "Plumber"),
//               Tab(text: "Carpenter"),
//             ],
//           ),
//         ),
//         // نستخدم TabBarView لعرض محتوى مختلف لكل تاب
//         body: TabBarView(
//           children: [
//             _buildProviderList("All"),         // محتوى تاب All
//             _buildProviderList("Electrician"), // محتوى تاب Electrician
//             _buildProviderList("Plumber"),     // محتوى تاب Plumber
//             _buildProviderList("Carpenter"),   // محتوى تاب Carpenter
//           ],
//         ),
//       ),
//     );
//   }
//
//   // دالة لبناء القائمة بناءً على نوع التخصص
//   Widget _buildProviderList(String category) {
//      return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Text("Showing Results for $category",
//               style: const TextStyle(color: Colors.grey, fontSize: 14)
//           ),
//         ),
//         Expanded(
//           child: ListView(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             children: _getFilteredProviders(category),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // دالة تجريبية لفلترة البيانات (محاكاة للبيانات الحقيقية)
//   List<Widget> _getFilteredProviders(String category) {
//     List<Map<String, String>> allProviders = [
//       {"name": "Alec Benjamin", "job": "Electrician"},
//       {"name": "Sara Jones", "job": "Plumber"},
//       {"name": "Henry Cavill", "job": "Electrician"},
//       {"name": "John Doe", "job": "Carpenter"},
//     ];
//
//     // إذا كانت التاب "All" نعرض الجميع، وإلا نفلتر حسب الوظيفة
//     var filtered = category == "All"
//         ? allProviders
//         : allProviders.where((p) => p['job'] == category).toList();
//
//     return filtered.map((p) => ProviderCard(name: p['name']!, job: p['job']!)).toList();
//   }
// }
//
//  class ProviderCard extends StatelessWidget {
//   final String name;
//   final String job;
//
//   const ProviderCard({super.key, required this.name, required this.job});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, spreadRadius: 2)],
//       ),
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const CircleAvatar(
//                 radius: 30,
//                 backgroundImage: AssetImage('assets/images/person.jpg'),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                         const SizedBox(width: 4),
//                         const Icon(Icons.check_circle, color: Colors.blue, size: 16),
//                         const Spacer(),
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(6)),
//                           child: Text(job, style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
//                         ),
//                       ],
//                     ),
//                     const Text("Service Provider", style: TextStyle(color: Colors.grey, fontSize: 10)),
//                     const SizedBox(height: 4),
//                     Row(
//                       children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.orange, size: 14)),
//                     ),
//                     const SizedBox(height: 8),
//                     Align(
//                       alignment: Alignment.centerRight, // بيحرك الصف كله لليمين
//                       child: const Row(
//                         mainAxisSize: MainAxisSize.min, // مهم جداً عشان الـ Row مياخدش العرض كله
//                         children: [
//                           Icon(Icons.work_outline, size: 14, color: Colors.grey),
//                           SizedBox(width: 4),
//                           Text("5+ Years of Experience", style: TextStyle(color: Colors.grey, fontSize: 11)),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFFEBEBFF),
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               ),
//               child: const Text("View Profile", style: TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.bold)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }