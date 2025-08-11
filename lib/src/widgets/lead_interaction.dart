import 'package:flutter/material.dart';
import 'package:sales_agent/src/utils/constants.dart';

import 'lead_bullets.dart';
import 'lead_email_preview.dart';

class LeadInteractionCard extends StatelessWidget {
  final String interactionDescription;
  final String interactionDate;
  final String nextFollowUp;
  final List<String> keyPoints;
  // final String followUpReminder;
  final EmailDetails emailDetails;

  const LeadInteractionCard({
    super.key,
    required this.interactionDescription,
    required this.interactionDate,
    required this.nextFollowUp,
    required this.keyPoints,
    // required this.followUpReminder,
    required this.emailDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Latest Interaction',
          style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(interactionDescription,style: TextStyle(color: Colors.grey,fontSize: 15),),
        const SizedBox(height: 6),
        Text(interactionDate, style:  TextStyle(color: primaryColor)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blue.shade100)
          ),
          child:  Text(
          'Next Follow up: $nextFollowUp',
           style:  TextStyle(fontWeight: FontWeight.w700,color: primaryColor),
           ),
        ),
        const Divider(height: 24),
        const Text(
          'Key Points to discuss',
          style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: keyPoints.map((point) => BulletPoint(text: point)).toList(),
        ),
        const SizedBox(height: 16),
        EmailPreviewBox(details: emailDetails),
      ],
    );
  }
}
