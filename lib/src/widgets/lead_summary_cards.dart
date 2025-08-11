import 'package:flutter/material.dart';

class LeadSummaryCard extends StatelessWidget {
  final String heading;
  final String cardCount;
  const LeadSummaryCard({
    super.key,
    required this.heading,
    required this.cardCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95,
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(heading, style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
            Text(cardCount, style: TextStyle(fontSize: 23,fontWeight: FontWeight.w700),),
          ],
        ),
      ),
    );
  }
}