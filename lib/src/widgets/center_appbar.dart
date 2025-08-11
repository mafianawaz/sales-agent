import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCenterAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  final VoidCallback? onPressed;

  const CustomCenterAppBar({
    super.key,
    required this.title,
    this.onPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text(title, style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
        child: GestureDetector(
          onTap: onPressed ?? ()=> Get.back(),
          child: Container(
            alignment: Alignment.center,
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 7),
              child: Icon(Icons.arrow_back_ios),
            ),
          ),
        ),
      ),
    );
  }
}
