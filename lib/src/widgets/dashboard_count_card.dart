import 'package:flutter/material.dart';
import '../utils/constants.dart';

class DashboardCountCard extends StatelessWidget {
  final String heading;
  final String cardCount;
  const DashboardCountCard({
    super.key,
    required this.heading,
    required this.cardCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 93,
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(heading, style: TextStyle(color: Colors.grey,fontSize: 16),),
            Text(cardCount, style: TextStyle(color: heading == "Total Leads" ? primaryColor : Colors.deepOrange,fontSize: 25,fontWeight: FontWeight.w700),),
          ],
        ),
      ),
    );
  }
}