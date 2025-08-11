import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class EngagementChartCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double avgReplyRate;
  final List<double> weeklyData; // Length should be 4

  const EngagementChartCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.avgReplyRate,
    required this.weeklyData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.email_outlined, color: Colors.green),
                const SizedBox(width: 5),
                Text(title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    "${avgReplyRate.toStringAsFixed(2)}%",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const Text("Avg Reply Rate",
                      style: TextStyle(color: Colors.green)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: bottomTitleWidgets,
                        reservedSize: 20,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 20,
                        reservedSize: 40,
                      ),
                    ),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: weeklyData
                          .asMap()
                          .entries
                          .map((e) => FlSpot(e.key.toDouble(), e.value))
                          .toList(),
                      isCurved: true,
                      color: Colors.green,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                  gridData: FlGridData(show: true, horizontalInterval: 20),
                  minY: 0,
                  maxY: 80,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 12);
    List<String> labels = ['Week 1', 'Week 2', 'Week 3', 'Week 4'];

    // ❗️Only allow labels at whole numbers (0,1,2,3)
    if (value % 1 != 0 || value < 0 || value >= labels.length) {
      return const SizedBox.shrink(); // hide label
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 6,
      child: Text(labels[value.toInt()], style: style),
    );
  }

}
