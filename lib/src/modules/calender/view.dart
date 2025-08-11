import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/calender/logic.dart';
import 'package:sales_agent/src/widgets/custom_appbar.dart';
import '../../widgets/calender_toggle_button.dart';
import '../../widgets/weekly_calender.dart';

class CalenderView extends StatelessWidget {
   CalenderView({super.key});
   final CalenderLogic controller = Get.put(CalenderLogic());

   @override
  Widget build(BuildContext context) {
    return GetBuilder(
    init: CalenderLogic(),
    builder: (logic){
      return Scaffold(
        appBar: CustomAppBar(title: 'Calender'),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
               Row(
               children: [
                 ViewToggleButtons(selectedView: controller.selectedView),
               ],
              ),
              SizedBox(height: 15,),
              Obx(() => controller.selectedView.value == 'Weekly'
               ?  WeeklyCalendarGridView()
               :  MonthlyCalendarGridView()
              ),
              SizedBox(height: 20,),
                // IncomingCallWidget(
                //   name: 'Dokes',
                //   phoneNumber: '+233 59 99 9999',
                //   avatarUrl: logo, // or use AssetImage
                //   onAccept: () {},
                //   onReject: () {},
                // )

                // Container(
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(14),
                //     border: Border.all(color: Colors.grey.shade200),
                //   ),
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Text(
                //           '18 June 2025',
                //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                //         ),
                //         SizedBox(height: 20,),
                //         SizedBox(
                //           height: 500,
                //           child: ListView.builder(
                //             shrinkWrap: true,
                //             itemCount: 3,
                //             itemBuilder: (context, index){
                //               final isOverdue = index % 2 == 0;
                //
                //               final date = isOverdue
                //                   ? DateTime.now().subtract(const Duration(days: 10)) // Past date
                //                   : DateTime.now().add(const Duration(days: 10));
                //               return FollowUpCardExpandable(
                //                 name: 'Ricardo Miles',
                //                 avatarUrl: 'https://i.pravatar.cc/150?img=1',
                //                 title: 'Nom du projet',
                //                 description:
                //                 'Ut enim ad minim veiam, quis nostrud exercice ullamco lAbis nisi ut Aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate.',
                //                 date: date,
                //               );
                //               },
                //           ),
                //         )
                //       ],
                //     ),
                //   ),
                // ),

              ],
            ),
          ),
        ),
      );
    });
  }
}


