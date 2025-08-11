import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'lead_bullets.dart';

class EmailPreviewBox extends StatelessWidget {
  final EmailDetails details;

  const EmailPreviewBox({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(10),
      ),
      padding:  EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Text(
         details.followUpReminder,
         style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.w700,
            fontSize: 20
          ),
         ),
          const SizedBox(height: 5),
          Divider(color: Colors.grey.shade400,),
          const SizedBox(height: 5),
          // Text(details.subject, style:  TextStyle(fontWeight: FontWeight.w600,fontSize: 15)),
          Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 16, color: Colors.black),
              children: [
                const TextSpan(
                  text: 'Subject: ',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: details.subject.replaceFirst('Subject: ', '')),
              ],
            ),
          ),

          const SizedBox(height: 10),
          Text(details.bodyIntro, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: details.resources.map((e) => BulletPoint(text: e)).toList(),
          ),
          const SizedBox(height: 8),
          // Text(details.closing, style: const TextStyle(fontSize: 15)),
          Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 16, color: Colors.black),
              children: [
                const TextSpan(text: "Let us know if you’d like to add anyone else to the demo or if there are specific areas you'd like us to focus on.\n\n"),
                const TextSpan(text: "Best regards,\n\n"),
                TextSpan(
                  text: "Jon Doe\n",
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: "Manager\n",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const TextSpan(text: "Memo Pilot",style: TextStyle(fontWeight: FontWeight.w700),),
              ],
            ),
          ),

          const SizedBox(height: 5),
          Divider(color: Colors.grey.shade400,),
          const SizedBox(height: 5),

          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.mail_outline),
              label: const Text("Send Email"),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class EmailDetails {
  final String followUpReminder;
  final String subject;
  final String bodyIntro;
  final List<String> resources;
  final String closing;

  EmailDetails({
    required this.followUpReminder,
    required this.subject,
    required this.bodyIntro,
    required this.resources,
    required this.closing,
  });
}
