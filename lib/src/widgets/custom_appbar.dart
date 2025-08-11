import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/settings/view.dart';
import '../utils/constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  final VoidCallback? onSettingPressed;
  final VoidCallback? onNotificationPressed;
  final VoidCallback? onSearchPressed;
  const CustomAppBar({
    super.key,
    required this.title,
    this.onSettingPressed,
    this.onNotificationPressed,
    this.onSearchPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text(title, style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 15),
          child: Row(
            children: [
              GestureDetector(
                onTap: onSettingPressed ?? ()=> Get.to(()=> SettingsView()),
                child: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(settings,),
                ),
              ),
              // SizedBox(width: 5,),
              // GestureDetector(
              //   onTap: onNotificationPressed,
              //   child: Container(
              //     height: 36,
              //     width: 36,
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       border: Border.all(color: Colors.grey),
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: Image.asset(notification,),
              //   ),
              // ),
              // SizedBox(width: 5,),
              // GestureDetector(
              //   onTap: onNotificationPressed,
              //   child: Container(
              //     height: 36,
              //     width: 36,
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       border: Border.all(color: Colors.grey),
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: Image.asset(search,),
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
