import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/call/view.dart';
import 'package:sales_agent/src/widgets/custom_outline_button.dart';
import 'package:sales_agent/src/widgets/popup_and_dialog.dart';
import '../../utils/constants.dart';
import '../../widgets/center_appbar.dart';
import '../../widgets/lead_email_preview.dart';
import '../../widgets/lead_interaction.dart';
import '../../widgets/lead_interaction_cards.dart';
import '../../widgets/lead_summary_cards.dart';
import 'logic.dart';

class LeadDetailsView extends StatelessWidget {
  const LeadDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: LeadDetailsLogic(),
     builder: (logic){
       return Scaffold(
         appBar: CustomCenterAppBar(title: 'Lead Details',),
         body: Padding(
           padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
           child: SingleChildScrollView(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Lead Info', style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
                          ElevatedButton(
                           style: ElevatedButton.styleFrom(
                           padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                           backgroundColor: primaryColor,
                           shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(10),
                           ),
                           ),
                           onPressed: (){
                             infoAboutLead(context);
                           },
                           child: Text('Add Info', style: TextStyle(color: Colors.white),)),
                        ],
                      ),
                      SizedBox(height: 10,),
                      CircleAvatar(
                        radius: 30,
                      ),
                      SizedBox(height: 5,),
                      Text('John Doe', style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(Icons.email,color: primaryColor,size: 18,),
                          SizedBox(width: 3,),
                          Text('email@gmail.com', style: TextStyle(fontSize: 15,color: Colors.grey),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(Icons.call,color: primaryColor,size: 18),
                          SizedBox(width: 3,),
                          Text('+17 234 47565', style: TextStyle(fontSize: 15,color: Colors.grey),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Image.asset(company),
                          SizedBox(width: 3,),
                          Text('Silicon Nexus', style: TextStyle(fontSize: 15,color: Colors.grey),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Divider(color: Colors.grey.shade300,),
                      Container(
                        width: mQ.width * 0.92,
                        height: mQ.height * 0.06,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Get.to(()=> CallView());
                          },
                          icon: Icon(Icons.wifi_calling_3_outlined,color: Colors.white,size: 20,),
                          label: Text('Call', style: TextStyle(color: Colors.white,fontSize: 16),),
                        ),
                      ),
                      SizedBox(height: 5,),
                      CustomOutlineButton(text: 'Mark Converted'),
                    ],
                  ),
                ),
                 SizedBox(height: 15,),
                 Text('Summary', style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
                 SizedBox(height: 10,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     LeadSummaryCard(
                       heading: 'Total Follow Ups',
                       cardCount: '18',),
                     LeadSummaryCard(
                       heading: 'Outgoing Calls',
                       cardCount: '18',),
                   ],
                 ),
                 SizedBox(height: 10,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     LeadSummaryCard(
                       heading: 'Incoming Calls',
                       cardCount: '18',),
                     LeadSummaryCard(
                       heading: 'Emails',
                       cardCount: '6',),
                   ],
                 ),
                 SizedBox(height: 20,),
                 LeadInteractionCard(
                   interactionDescription:
                   'To introduce our new product line and qualify the lead for potential partnership.',
                   interactionDate: '12 Apr, 2025 • 18 minutes',
                   nextFollowUp: '12 July, 2025 05:00 PM',
                   keyPoints: [
                     'Looking for a scalable CRM solution for a 25-member sales team.',
                     'Currently using outdated tools and facing issues with lead tracking and reporting.',
                     'Interested in automation and integration with Slack and HubSpot.',
                   ],
                   emailDetails: EmailDetails(
                     followUpReminder: 'You called 1 time X days ago - try sending a follow up email or calling again',
                     subject: 'Subject: Product Demo Scheduled for May 24 + Follow-Up Details',
                     bodyIntro:
                     'Hi Jane,\n\nThank you for your interest in our platform. I\'ve scheduled a product demo for May 24 with you and your IT manager — we’re looking forward to walking you through the features and answering any questions you might have.\n\nAs a follow-up, please find the resources below to help you explore the platform further:',
                     resources: [
                       'Trial Access: [Your Trial Link or Credentials]',
                       'Pricing Overview: [Link or attachment to pricing sheet]',
                       'Feature Comparison Sheet: [Link or attachment comparing key features]',
                     ],
                     closing:
                     "Let us know if you’d like to add anyone else to the demo or if there are specific areas you'd like us to focus on.\n\nBest regards,\n\nJon Doe\nManager\nMemo Pilot",
                   ),
                 ),
                 SizedBox(height: 20,),
                 Divider(color: Colors.grey.shade300,),
                 Text('Recent Interactions', style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
                 SizedBox(height: 10,),
                 SizedBox(
                   height: 500,
                   width: double.infinity,
                   child: ListView(
                     shrinkWrap: true,
                     children: [
                       ExpandableInteractionCard(
                         dateTime: '12 Apr, 2025 06:30 PM',
                         topic: 'Topic Name',
                         previewText: 'Hi Jane, Thank you for your interest...',
                         fullText: '''
                         Hi Jane,
                         Thank you for your interest in our platform. I've scheduled a product demo for May 24...
                   
                         • Trial Access: [link]
                         • Pricing Overview: [link]
                         • Comparison Sheet: [link]
                          ''',
                       ),
                       ExpandableInteractionCard(
                         dateTime: '12 Apr, 2025 06:30 PM',
                         topic: 'Topic Name',
                         previewText: 'Nunc ornare, massa vitae venenatis...',
                         fullText: 'Full details for this interaction...',
                       ),
                     ],
                   ),
                 )

               ],
             ),
           ),
         ),
       );
     }
    );
  }
}
