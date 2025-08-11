import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/lead_details/view.dart';
import 'package:sales_agent/src/modules/leads/logic.dart';
import 'package:sales_agent/src/widgets/custom_appbar.dart';
import 'package:sales_agent/src/widgets/leads_card.dart';
import 'package:sales_agent/src/widgets/popup_and_dialog.dart';
import '../../utils/constants.dart';

class LeadsView extends StatelessWidget {
  const LeadsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: LeadsLogic(),
      builder: (logic){
      return Scaffold(
        appBar: CustomAppBar(title: 'Leads'),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(calender,color: Colors.black87,),
                      ),
                      SizedBox(width: 5,),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(import,color: Colors.black87,),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      addLeadDialog(context);
                    },
                    icon: Icon(Icons.add_circle_outline,color: Colors.white,),
                    label: Text('Add Lead', style: TextStyle(color: Colors.white),),
                  ),
                ],
              ),
              SizedBox(height: 5,),
              Divider(color: Colors.grey.shade300,),
              SizedBox(height: 5,),
              Expanded(
                child: ListView.builder(
                itemCount: 2,
                itemBuilder: (index,context){
                  return GestureDetector(
                    onTap: (){
                      Get.to(()=> LeadDetailsView());
                    },
                    child: LeadsCard(
                     name: 'Mira Vaccaro',
                     stringImage: logo,
                     startupText: 'Startup',
                     onEmailPressed: (){},
                     onCallPressed: (){},
                     email: 'Email@gmail.com',
                     phone: '+17 324 2828',
                     company: 'Silicon Nexus'),
                  );
                },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
