import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/settings/update_password/logic.dart';
import 'package:sales_agent/src/widgets/custom_text_form_field.dart';

import '../../../utils/constants.dart';
import '../../../utils/strings.dart';
import '../../../widgets/center_appbar.dart';

class UpdatePasswordView extends StatelessWidget {
  const UpdatePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: UpdatePasswordLogic(),
      builder: (logic){
      return Scaffold(
        appBar: CustomCenterAppBar(title: 'Update Password'),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20,),
                GetX<UpdatePasswordLogic>(
                  initState: (_) {},
                  builder: (logic) {
                    return CustomInputTextField(
                      heading: 'Old Password',
                      obscureText: logic.obscureOldPassword.value,
                      controller: logic.oldPasswordController,
                      onTogglePasswordStatus: () => logic.obscureOldPassword.toggle(),
                      validate: (value) {
                        if ((value ?? "").isEmpty) {
                          return ErrorStrings.passwordReq;
                        }
                        return null;
                      }, hintText: '',
                    );
                  },
                ),
                SizedBox(height: 10),
                GetX<UpdatePasswordLogic>(
                  initState: (_) {},
                  builder: (logic) {
                    return CustomInputTextField(
                      heading: 'New Password',
                      controller: logic.newPasswordController,
                      obscureText: logic.obscurePassword.value,
                      onTogglePasswordStatus: () => logic.obscurePassword.toggle(),
                      validate: (value) {
                        if ((value ?? "").isEmpty) {
                          return ErrorStrings.passwordReq;
                        }
                        return null;
                      }, hintText: '',
                    );
                  },
                ),
                SizedBox(height: 10,),
                GetX<UpdatePasswordLogic>(
                  initState: (_) {},
                  builder: (logic) {
                    return CustomInputTextField(
                      heading: 'Confirm Password',
                      obscureText: logic.obscureConfirmPassword.value,
                      onTogglePasswordStatus: () => logic.obscureConfirmPassword.toggle(),
                      controller: logic.confirmPasswordController,
                      validate: (value) {
                        if ((value ?? "").isEmpty) {
                          return ErrorStrings.passwordReq;
                        }
                        if (value!=logic.newPasswordController.text) {
                          return ErrorStrings.passwordNotMatch;
                        }
                        return null;
                      },
                      hintText: '',
                    );
                  },
                ),
                SizedBox(height: 20,),
                Divider(color: Colors.grey.shade300,),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            side: BorderSide(color: Colors.grey.shade300,width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: (){ Get.back();}, child: Text('Cancel', style: TextStyle(color: Colors.grey),)),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: (){}, child: Text('Save',style: TextStyle(color: Colors.white))),
                    )
                  ],
                )

              ],
            ),
          ),
        ),
      );
    });
  }
}
