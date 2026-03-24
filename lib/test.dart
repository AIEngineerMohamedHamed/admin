import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Dashboard', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: "Overview", action: "This Month"),
            const SizedBox(height: 12),
            // شبكة الإحصائيات العلوية
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: const [
                StatCard(title: "Total Users", value: "800k", percent: "12.83%", isUp: true),
                StatCard(title: "Providers", value: "300+", percent: "3.03%", isUp: true),
                StatCard(title: "Total Orders", value: "200+", percent: "7.03%", isUp: true),
                StatCard(title: "Total Revenue", value: "2.5 M", percent: "5.03%", isUp: true),
              ],
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: "Order Road Map", action: "This Month"),
            const SizedBox(height: 12),
            const OrderRoadMapCard(),
            const SizedBox(height: 24),
            const SectionHeader(title: "Overall Growth", action: "This Month"),
            const SizedBox(height: 12),
            const GrowthBarChartCard(),
          ],
        ),
      ),
    );
  }
}

// مكون كرت الإحصائيات الصغير
class StatCard extends StatelessWidget {
  final String title, value, percent;
  final bool isUp;
  const StatCard({super.key, required this.title, required this.value, required this.percent, required this.isUp});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFEBEBFF), borderRadius: BorderRadius.circular(4)),
                child: Text(percent, style: const TextStyle(color: Colors.indigo, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// مكون الرسم البياني الدائري (Order Road Map)
class OrderRoadMapCard extends StatelessWidget {
  const OrderRoadMapCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Overall Order Received", style: TextStyle(color: Colors.grey, fontSize: 12)),
                const Text("105+", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _buildLegend(Colors.black, "Completed Order"),
                _buildLegend(Colors.green, "In Progress Order"),
                _buildLegend(Colors.orange, "Pending Order"),
              ],
            ),
          ),
          SizedBox(
            height: 120,
            width: 120,
            child: Stack(
              children: [
                PieChart(PieChartData(
                  sectionsSpace: 0,
                  centerSpaceRadius: 30,
                  sections: [
                    PieChartSectionData(color: Colors.black, value: 40, radius: 15, showTitle: false),
                    PieChartSectionData(color: Colors.green, value: 30, radius: 12, showTitle: false),
                    PieChartSectionData(color: Colors.orange, value: 20, radius: 9, showTitle: false),
                  ],
                )),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          CircleAvatar(radius: 4, backgroundColor: color),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

// مكون الرسم البياني بالأعمدة (Overall Growth)
class GrowthBarChartCard extends StatelessWidget {
  const GrowthBarChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 100,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, m) => Text(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][v.toInt() % 6], style: const TextStyle(fontSize: 10)))),
            rightTitles: const AxisTitles(),
            topTitles: const AxisTitles(),
          ),
          gridData: const FlGridData(show: true, drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          barGroups: [
            _makeGroupData(0, 20, 60),
            _makeGroupData(1, 30, 50),
            _makeGroupData(2, 45, 90),
            _makeGroupData(3, 15, 55),
            _makeGroupData(4, 35, 60),
            _makeGroupData(5, 10, 30),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y1, color: Colors.green, width: 8, borderRadius: BorderRadius.circular(2)),
      BarChartRodData(toY: y2, color: const Color(0xFF0A0E16), width: 8, borderRadius: BorderRadius.circular(2)),
    ]);
  }
}

// مكون ترويسة القسم
class SectionHeader extends StatelessWidget {
  final String title, action;
  const SectionHeader({super.key, required this.title, required this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(action, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}