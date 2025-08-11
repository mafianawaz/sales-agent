import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/call_analytics/logic.dart';
import 'package:sales_agent/src/widgets/call_analytic_cards.dart';
import 'package:sales_agent/src/widgets/custom_appbar.dart';
import '../../utils/constants.dart';
import '../../widgets/email_trend_chart.dart';
import '../../widgets/weekly_overview_chart.dart';

class CallAnalyticsView extends StatelessWidget {
  const CallAnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
     init: CallAnalyticsLogic(),
     builder: (logic){
       return Scaffold(
         appBar: CustomAppBar(title: 'Call Analytics',),
         body: Padding(
           padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
           child: SingleChildScrollView(
             child: Column(
               children: [
                 Column(
                   children:  [
                     AnalyticsSummaryCard(
                       title: 'Total Leads Assigned',
                       total: 261,
                       thisWeekText: 'This Week',
                       thisWeekCount: 45,
                       growthPercent: 12,
                       icon: user,
                       accentColor: Colors.blue,
                     ),
                     AnalyticsSummaryCard(
                       title: 'Total Calls Initiated',
                       total: 186,
                       thisWeekText: 'This Week',
                       thisWeekCount: 32,
                       growthPercent: 8,
                       icon: call,
                       accentColor: Colors.green,
                     ),
                     AnalyticsSummaryCard(
                       title: 'Follow-ups Scheduled',
                       total: 117,
                       thisWeekText: 'This Week',
                       thisWeekCount: 18,
                       growthPercent: 15,
                       icon: calender,
                       accentColor: Colors.purple,
                     ),
                     AnalyticsSummaryCard(
                       title: 'Leads Add',
                       total: 94,
                       thisWeekText: 'This Week',
                       thisWeekCount: 15,
                       growthPercent: -3,
                       icon: tick,
                       accentColor: Colors.orange,
                     ),
                   ],
                 ),
                 SizedBox(height: 10,),
                 WeeklyBarChart(
                 title: "Weekly Activity Overview",
                 subtitle: "Leads, calls, and follow-ups by day",
                 days: ["Mon", "Tue", "Wed", "Thu", "Fri"],
                 data: [
                 [45, 33, 18],
                 [52, 38, 24],
                 [48, 36, 22],
                 [60, 42, 29],
                 [55, 39, 26],
                 ],
                ),
                 SizedBox(height: 20,),
                 EngagementChartCard(
                   title: "Email Engagement Trends",
                   subtitle: "Open and click rates over the past month",
                   avgReplyRate: 69.75,
                   weeklyData: [65, 70, 66, 68],
                 ),
                 SizedBox(height: 20,),



               ],
             ),
           ),
         ),
       );
     }
    );
  }
}
