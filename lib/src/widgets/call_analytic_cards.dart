import 'package:flutter/material.dart';


class AnalyticsSummaryCard extends StatelessWidget {
  final String title;
  final int total;
  final String thisWeekText;
  final int thisWeekCount;
  final double growthPercent;
  final String icon;
  final Color accentColor;

  const AnalyticsSummaryCard({
    super.key,
    required this.title,
    required this.total,
    required this.thisWeekText,
    required this.thisWeekCount,
    required this.growthPercent,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = growthPercent >= 0;
    final growthColor = isPositive ? Colors.green : Colors.red;
    final arrow = isPositive ? Icons.trending_up : Icons.trending_down;

    return Stack(
      children: [
        // Card with padding left to accommodate the colored line
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.only(left: 8), // space for the colored line
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$total',
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              "$thisWeekText: $thisWeekCount",
                              style: TextStyle(
                                color: accentColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Icon(arrow, color: growthColor, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            "${growthPercent.toStringAsFixed(0)}%",
                            style: TextStyle(
                              color: growthColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                // Right icon
                Image.asset(icon,color: accentColor.withOpacity(0.8),)
              ],
            ),
          ),
        ),
        // Colored vertical strip
        Positioned(
          top: 8,
          bottom: 8,
          left: 8,
          child: Container(
            width: 5,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
              // border: Border.all(color: accentColor),
            ),
          ),
        ),
      ],
    );
  }
}
