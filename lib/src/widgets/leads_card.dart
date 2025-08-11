import 'package:flutter/material.dart';
import '../utils/constants.dart';

class LeadsCard extends StatelessWidget {
  final String name;
  final String stringImage;
  final String startupText;
  final String email;
  final String phone;
  final String company;
  final VoidCallback? onEmailPressed;
  final VoidCallback? onCallPressed;

  const LeadsCard({
    super.key,
    required this.name,
    required this.stringImage,
    required this.startupText,
    required this.onEmailPressed,
    required this.onCallPressed,
    required this.email,
    required this.phone,
    required this.company,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.blue.shade50,
                    child: Image.asset(stringImage,),
                  ),
                  SizedBox(width: 5,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16
                      ),),
                      SizedBox(height: 5,),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 5,horizontal: 8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300)
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(startupText, style: TextStyle(
                            ),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(onPressed: onEmailPressed, icon: Icon(Icons.email_outlined,color: primaryColor,)),
                  IconButton(onPressed: onCallPressed, icon: Icon(Icons.call_outlined,color: primaryColor,)),
                ],
              ),
            ],
          ),
          SizedBox(height: 5,),
          Divider(color: Colors.grey.shade300,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Email', style: TextStyle(color: Colors.grey, fontSize: 16),),
              Text(email, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
            ],
          ),
          SizedBox(height: 5,),
          Divider(color: Colors.grey.shade300,),
          SizedBox(height: 5,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Phone', style: TextStyle(color: Colors.grey, fontSize: 16),),
              Text(phone, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
            ],
          ),
          SizedBox(height: 5,),
          Divider(color: Colors.grey.shade300,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Company', style: TextStyle(color: Colors.grey, fontSize: 16),),
              Text(company, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
            ],
          ),
          SizedBox(height: 5,),
        ],
      ),
    );
  }
}
