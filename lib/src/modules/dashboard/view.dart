import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/utils/constants.dart';
import 'package:sales_agent/src/widgets/custom_appbar.dart';
import 'package:sales_agent/src/widgets/dashboard_count_card.dart';
import '../../widgets/custom_tab_bar.dart';
import '../../widgets/dashboard_cards.dart';
import '../call/twilio_call/view.dart';
import 'logic.dart';


class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: DashboardLogic(),
      builder: (logic){
        return Scaffold(
          appBar: CustomAppBar(title: 'Dashboard',),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DashboardCountCard(heading: 'Total Leads', cardCount: '24'),
                    DashboardCountCard(heading: 'Follow-Ups Today', cardCount: '5'),
                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 60,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          topLeft: Radius.circular(10),
                        ),
                        // border: Border.all(color: accentColor),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        child: Center(child: Text('2 Due for today follow-ups, 1 overdue follow-ups',style: TextStyle(fontSize: 14),)),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 5,),
                Divider(color: Colors.grey.shade300,),
                SizedBox(height: 5,),
                Obx((){
                return   CustomTabSwitcher(selectedIndex: logic.selectedTab.value, onTabSelected: (int ) {
                  logic.selectedTab.value = int;
                },);
              }),
                SizedBox(height: 10,),
                Expanded(
                  child: ListView.builder(
                  itemCount: 2,
                  itemBuilder: (index,context){
                    return  DashboardLeadCard(
                      status: 'In Progress',
                      followupName: 'Enterprise SaaS Integration',
                      companyName: 'FinTech Corp',
                      daysAgo: 'Last activity 4 days ago',
                      followupStatus: "• Follow-up overdue",
                      details: 'Spoke to Sarah (CTO at FinTech Corp) about integration. She requested a sandbox trial. No follow-up in 4 days.',
                      onCallPressed: (){
                        Get.to(()=> DialerView());
                      },
                    );
                  }
                  ),
                ),

              ],
            ),
          ),
        );
      },);
  }
}






// class FollowUpPage extends StatefulWidget {
//   @override
//   _FollowUpPageState createState() => _FollowUpPageState();
// }
//
// class _FollowUpPageState extends State<FollowUpPage> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   final List<Map<String, dynamic>> followUps = [
//     {
//       'status': 'In Progress',
//       'initials': 'SJ',
//       'title': 'Enterprise SaaS Integration',
//       'company': 'FinTech Corp',
//       'lastActivity': 'Last activity 4 days ago',
//       'overdue': true,
//       'details':
//       'Spoke to Sarah (CTO at FinTech Corp) about integration. She requested a sandbox trial. No follow-up in 4 days.',
//     },
//     // Add more if needed
//   ];
//
//   @override
//   void initState() {
//     _tabController = TabController(length: 3, vsync: this);
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//
//   Widget buildTabBar() {
//     return TabBar(
//       padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
//       controller: _tabController,
//       labelColor: Colors.white,
//       unselectedLabelColor: Colors.black,
//       indicator: BoxDecoration(
//         color: Colors.blue,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       tabs: const [
//         Tab(text: 'All'),
//         Tab(text: 'Due for today'),
//         Tab(text: 'Overdue'),
//       ],
//     );
//   }
//
//   Widget buildFollowUpCard(Map<String, dynamic> item) {
//     return DashboardLeadCard(
//       status: 'In Progress',
//       followupName: 'Enterprise SaaS Integration',
//       companyName: 'FinTech Corp',
//       daysAgo: 'Last activity 4 days ago',
//       followupStatus: "• Follow-up overdue",
//       details: 'Spoke to Sarah (CTO at FinTech Corp) about integration. She requested a sandbox trial. No follow-up in 4 days.',
//     );
//   }
//
//   Widget buildTabContent(List<Map<String, dynamic>> data) {
//     return ListView.builder(
//       itemCount: data.length,
//       itemBuilder: (context, index) => buildFollowUpCard(data[index]),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final all = followUps;
//     final List<Map<String, dynamic>> today = []; // Add filtering logic
//     final overdue = followUps.where((item) => item['overdue']).toList();
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Custom TabBar Example")),
//       body: Column(
//         children: [
//           buildTabBar(),
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 buildTabContent(all),
//                 buildTabContent(today),
//                 buildTabContent(overdue),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

