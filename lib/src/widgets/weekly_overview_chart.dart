import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

// class WeeklyActivityOverview extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(15.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Weekly Activity Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
//             SizedBox(height: 4),
//             Text("Leads, calls, and follow-ups by day", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
//             SizedBox(height: 16),
//             AspectRatio(
//               aspectRatio: 1.2,
//               child: BarChart(
//                 BarChartData(
//                   barGroups: _barGroups,
//                   titlesData: FlTitlesData(
//                     leftTitles: AxisTitles(
//                       sideTitles: SideTitles(showTitles: true, reservedSize: 30),
//                     ),
//                     rightTitles: AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                     topTitles: AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                     bottomTitles: AxisTitles(
//                       sideTitles: SideTitles(
//                         showTitles: true,
//                         getTitlesWidget: _bottomTitles,
//                       ),
//                     ),
//                   ),
//                   borderData: FlBorderData(show: false),
//                   gridData: FlGridData(show: true),
//                   barTouchData: BarTouchData(enabled: false),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<BarChartGroupData> get _barGroups {
//     final data = [
//       [45, 33, 18], // Mon
//       [52, 38, 24], // Tue
//       [48, 36, 22], // Wed
//       [60, 42, 29], // Thu
//       [55, 39, 26], // Fri
//     ];
//
//     return List.generate(data.length, (i) {
//       return BarChartGroupData(
//         x: i,
//         barRods: List.generate(3, (j) {
//           return BarChartRodData(
//             toY: data[i][j].toDouble(),
//             color: _barColor(j),
//             width: 8,
//             borderRadius: BorderRadius.circular(2),
//           );
//         }),
//         barsSpace: 4,
//       );
//     });
//   }
//
//   Color _barColor(int index) {
//     switch (index) {
//       case 0:
//         return Colors.blue;    // Leads
//       case 1:
//         return Colors.green;   // Calls
//       case 2:
//         return Colors.purple;  // Follow-ups
//       default:
//         return Colors.grey;
//     }
//   }
//
//   Widget _bottomTitles(double value, TitleMeta meta) {
//     const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
//     return SideTitleWidget(
//       axisSide: meta.axisSide,
//       space: 8,
//       child: Text(days[value.toInt()], style: TextStyle(fontSize: 12)),
//     );
//   }
// }



class WeeklyBarChart extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> days;
  final List<List<int>> data; // [[Leads, Calls, Followups], ...]

  const WeeklyBarChart({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.days,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1.2,
              child: BarChart(
                BarChartData(
                  barGroups: _buildBarGroups(),
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true, reservedSize: 28),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: _bottomTitles,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barTouchData: BarTouchData(enabled: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups() {
    return List.generate(data.length, (i) {
      return BarChartGroupData(
        x: i,
        barsSpace: 4,
        barRods: List.generate(3, (j) {
          return BarChartRodData(
            toY: data[i][j].toDouble(),
            color: _barColor(j),
            width: 8,
            borderRadius: BorderRadius.circular(2),
          );
        }),
      );
    });
  }

  Color _barColor(int index) {
    switch (index) {
      case 0:
        return Colors.blue;    // Leads
      case 1:
        return Colors.green;   // Calls
      case 2:
        return Colors.purple;  // Follow-ups
      default:
        return Colors.grey;
    }
  }

  Widget _bottomTitles(double value, TitleMeta meta) {
    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 8,
      child: Text(days[value.toInt()], style: const TextStyle(fontSize: 12)),
    );
  }
}
