import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/settings/profile/logic.dart';

import '../../../widgets/center_appbar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ProfileLogic(),
      builder: (logic){
      return Scaffold(
        appBar: CustomCenterAppBar(title: 'Profile'),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              Text('Personal Information', style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
              Text('Update your photo and personal details here.', style: TextStyle(fontSize: 15,color: Colors.grey),),
              SizedBox(height: 10,),
              Divider(color: Colors.grey.shade300,),
              SizedBox(height: 10,),
              Row(
                children: [
                  CircleAvatar(
                    radius: 60,
                  ),
                  SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text('John Doe', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),),
                      Text('Sales Agent', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Colors.grey),),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20,),
              Text('Info', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
              SizedBox(height: 20,),
              Divider(color: Colors.grey.shade300,),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,),),
                  Text('Maria Westervelt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,),),
                ],
              ),
              SizedBox(height: 5,),
              Divider(color: Colors.grey.shade300,),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Email', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,),),
                  Text('maria@gmail.com', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,),),
                ],
              ),
              SizedBox(height: 5,),
              Divider(color: Colors.grey.shade300,),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Phone', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,),),
                  Text('12345', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,),),
                ],
              ),
              SizedBox(height: 5,),
            ],
          ),
        ),
      );
    });
  }
}
