import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/settings/logic.dart';
import 'package:sales_agent/src/modules/settings/profile/view.dart';
import 'package:sales_agent/src/modules/settings/update_password/view.dart';
import 'package:sales_agent/src/widgets/center_appbar.dart';
import 'package:sales_agent/src/widgets/custom_button.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: SettingsLogic(),
      builder: (logic){
      return Scaffold(
        appBar: CustomCenterAppBar(title: 'Settings'),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
          child: Column(
            children: [
              SizedBox(height: 20,),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                  ),
                  SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('John Doe', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),),
                      Text('JohnDoe@gmail.com', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Colors.grey),),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20,),
              ListTile(
                onTap: (){
                  Get.to(()=> ProfileView());
                },
                leading: Icon(Icons.perm_identity,color: Colors.grey,size: 30,),
                title: Text('Profile', style: TextStyle(color: Colors.black54,fontSize: 17,fontWeight: FontWeight.w500),),
              ),
              Divider(color: Colors.grey.shade300,),
              ListTile(
                onTap: (){
                  Get.to(()=> UpdatePasswordView());
                },
                leading: Icon(Icons.settings_outlined,color: Colors.grey,size: 30,),
                title: Text('Update Password', style: TextStyle(color: Colors.black54,fontSize: 17,fontWeight: FontWeight.w500)),
              ),
              Spacer(),
              CustomButton(text: 'Logout',onPressed: (){},),
              SizedBox(height: 20,),
            ],
          ),
        ),
      );
    });
  }
}
