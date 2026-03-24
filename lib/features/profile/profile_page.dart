import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:admin_asser_side/features/profile/update_profile_page.dart';
import 'package:flutter/material.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
   bool isUserMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/person.jpg'),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Henry Cavil',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Text('Service Provider',
                            style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.w400)),
                        Row(
                          children: List.generate(
                              5, (index) => const Icon(Icons.star, color: Colors.amber, size: 20)),
                        ),
                      ],
                    ),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined))
                ],
              ),
              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard(Icons.help_outline, 'Queries',() {
                    
                  },),
                  _buildStatCard(Icons.wallet, 'User Profile',() {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => EditUserProfileScreen(),));
                  },),
                  _buildStatCard(Icons.bar_chart, 'User Activity',() {
                    
                  },),
                ],
              ),
              const SizedBox(height: 30),

              const Text('General', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

              // 2. تحديث استدعاء الزر ليعمل
              _buildListTile(
                Icons.person_outline,
                'Switch to User',
                subtitle: 'Shift from provider to user',
                trailing: Switch(
                  value: isUserMode, // القيمة الحالية
                  activeColor: ColorManger.primaryColor, // لون الزر عند التفعيل (اختياري)
                  onChanged: (bool value) {
                    setState(() {
                      isUserMode = value; // تحديث الحالة وإعادة بناء الواجهة
                    });
                  },
                ),
              ),

              _buildListTile(Icons.notifications_none, 'Notification', subtitle: 'Turn on or off Notification setting'),
              _buildListTile(Icons.assignment_outlined, 'Agreements', subtitle: 'View Agreement Policy'),
              _buildListTile(Icons.lock_outline, 'Password', subtitle: 'Set App Password'),
              _buildListTile(Icons.logout, 'Logout', showArrow: false),

              const SizedBox(height: 20),
              const Text('Feedback', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _buildListTile(Icons.chat_bubble_outline, 'App Feedback', subtitle: 'Add feedback about app'),
              _buildListTile(Icons.bug_report_outlined, 'Bug Report', subtitle: 'Report any kind of bug or Error'),

              const SizedBox(height: 20),
              const Text('Legals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _buildListTile(Icons.shield_outlined, 'Privacy Policy', subtitle: 'Set your Privacy'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String label,VoidCallback ontap) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, {String? subtitle, Widget? trailing, bool showArrow = true}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey, width: 0.5),
        ),
        child: Icon(icon, color: Colors.black87),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
      trailing: trailing ?? (showArrow ? const Icon(Icons.arrow_forward_ios, size: 16) : null),
      onTap: () {},
    );
  }
}