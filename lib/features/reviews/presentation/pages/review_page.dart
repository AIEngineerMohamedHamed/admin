import 'package:admin_asser_side/core/widgets/appbar_content.dart';
import 'package:admin_asser_side/features/documents_invoices/presentation/pages/documentation_invoices_page.dart';
import 'package:flutter/material.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
     _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBarContent(title: "Reviews", icon1: Icons.arrow_back_ios_outlined, icon2: Icons.share, context: context, ontap:  () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DocumentationInvoicesPage(),));
      },),
      body: Column(
        children: [
          // Functional TabBar
          TabBar(
            controller: _tabController,
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            tabs: const [
              Tab(text: "Overall"),
              Tab(text: "Review"),
              Tab(text: "About"),
            ],
          ),
          const Divider(height: 1),

          // Using Expanded + TabBarView if you want different pages,
          // or just keep your ScrollView for this specific "Review" tab:
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                const Center(child: Text("Overall Statistics")),
                _buildReviewList(), // هذا التبويب سيحتوي على الـ 5 مراجعات بالداخل
                const Center(child: Text("About the Store")),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewList() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Overall Rating", style: TextStyle(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 8),
          _buildRatingHeader(),
          const SizedBox(height: 35),
          const Text("Recent Reviews", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 20),

          // تكرار عنصر المراجعة 5 مرات بشكل ذكي
          ...List.generate(5, (index) => _buildReviewTile(
            name: "Martin Smith ${index + 1}", // تمييز الأسماء اختيارياً
            time: "2 min ago",
            review: "Excellent quality produce and fast delivery! Everything was fresh and neatly packed.",
            imgUrl: "assets/images/person.jpg",
          )),
        ],
      ),
    );
  }
  Widget _buildRatingHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrapping in Expanded here is okay because it's inside a Row
        // and will fill the horizontal width.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text("4.5", style: TextStyle(fontSize: 48, fontWeight: FontWeight.w800, height: 1)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStarRow(4.5),
                      const Text("200K+ Reviews", style: TextStyle(color: Colors.grey, fontSize: 11)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Removed Expanded from here!
              Column(
                children: [
                  _buildRatingBar("Excellent", 0.9, Colors.green),
                  _buildRatingBar("Good", 0.75, Colors.lightGreen),
                  _buildRatingBar("Average", 0.55, Colors.orange),
                  _buildRatingBar("Below Avg", 0.2, Colors.yellow[700]!),
                  _buildRatingBar("Poor", 0.1, Colors.red),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  // Refactored helper for the back/share buttons
  Widget _buildHeaderButton(IconData icon, double size, {bool isAction = false}) {
    return Padding(
      padding: EdgeInsets.only(left: isAction ? 0 : 15, right: isAction ? 15 : 0),
      child: IconButton(
        icon: CircleAvatar(
          backgroundColor: const Color(0xFFF3F4F9),
          child: Icon(icon, size: size, color: Colors.black),
        ),
        onPressed: () {},
      ),
    );
  }

  Widget _buildStarRow(double rating) {
    return Row(
      children: List.generate(5, (i) => Icon(
          Icons.star_rounded,
          color: i < rating.floor() ? const Color(0xFFFFB300) : Colors.grey[300],
          size: 22
      )),
    );
  }

// ... (Keep your _buildRatingBar and _buildReviewTile logic)
}
  // ويدجت التبويبات العلوية
  Widget _buildTabItem(String label, {required bool isActive}) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 3,
          width: 50,
          decoration: BoxDecoration(
            color: isActive ? Colors.black : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  // ويدجت أشرطة التقييم
  Widget _buildRatingBar(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(width: 75, child: Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: const Color(0xFFF0F0F0),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت عنصر المراجعة
  Widget _buildReviewTile({required String name, required String time, required String review, required String imgUrl}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(radius: 22, backgroundColor: Colors.grey[200], backgroundImage: AssetImage(imgUrl)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: List.generate(5, (i) => const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 16)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.more_vert, size: 20, color: Colors.grey),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 15),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.5),
              children: [
                TextSpan(text: review),
                const TextSpan(
                  text: " Read More",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        const SizedBox(height: 20),
      ],
    );
  }
