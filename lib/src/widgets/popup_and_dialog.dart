import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/utils/constants.dart';
import 'package:sales_agent/src/widgets/custom_text_form_field.dart';

import '../utils/strings.dart';

void callMappedPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  "Call details mapped\nSuccessfully!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700
                  ),
              ),
              SizedBox(height: 15),
              Text(
                "Your call script Successfully added in\nthe related lead section.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 7,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child:  Text(
                    'Ok',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void mapLeadPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Map Lead Successfully\nadded!",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700
                ),
              ),
              SizedBox(height: 15),
              Text(
                "This number has been added\nSuccessfully in the 'john Doe' lead module.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 7,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child:  Text(
                    'Ok',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void infoAboutLead(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 15,vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Info about lead",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600
                      ),
                    ),
                    IconButton(onPressed: (){
                      Get.back();
                    }, icon: Icon(Icons.close))
                  ],
                ),
                Divider(color: Colors.grey.shade300,),
                SizedBox(height: 10),
                Text(
                  "About lead",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  maxLines: 10,
                  decoration: InputDecoration(
                    hintText: 'Enter',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: primaryColor,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  ),
                ),
                SizedBox(height: 25),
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
                          onPressed: (){}, child: Text('Submit',style: TextStyle(color: Colors.white))),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}

void addLeadDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 15,vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Add Lead",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600
                      ),
                    ),
                    IconButton(onPressed: (){
                      Get.back();
                    }, icon: Icon(Icons.close))
                  ],
                ),
                Divider(color: Colors.grey.shade300,),
                SizedBox(height: 10),
                CustomInputTextField(
                  heading: 'Lead Name',
                  hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.nameReq;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                  heading: 'Company',
                  hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Email',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.emailReq;
                      }
                      if (!GetUtils.isEmail(value!)) {
                        return ErrorStrings.emailInvalid;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Phone Number',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.phoneInvalid;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Other Phones',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.phoneInvalid;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'City',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'State',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Zip Code',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Address',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'About lead',
                    hintText: 'Enter',
                    maxLines: 3,
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 25),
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
                          onPressed: (){}, child: Text('Submit',style: TextStyle(color: Colors.white))),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}

void mapLeadDialog(BuildContext context,) {
  final controller = Get.put(LeadController());

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 15,vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Map Lead",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600
                      ),
                    ),
                    IconButton(onPressed: (){
                      Get.back();
                    }, icon: Icon(Icons.close))
                  ],
                ),
                Divider(color: Colors.grey.shade300,),
                SizedBox(height: 10),
                CustomInputTextField(
                  heading: 'Phone Number',
                  hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.requireField;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Email',
                    hintText: 'Enter',
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.emailReq;
                      }
                      if (!GetUtils.isEmail(value!)) {
                        return ErrorStrings.emailInvalid;
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10),
                CustomInputTextField(
                    heading: 'Lead Name',
                    hintText: 'Search by name',
                    maxLines: 2,
                    onChange: controller.onSearchChanged,
                    rightIcon: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: (){
                            if (controller.searchText.value.trim().isNotEmpty &&
                                !controller.filteredLeads.any((lead) =>
                                lead.name.toLowerCase() ==
                                    controller.searchText.value.toLowerCase())) {
                              controller.addNewLead(controller.searchText.value.trim());
                            }
                          }, child: Text('Add New',style: TextStyle(color: Colors.white))),
                    ),
                ),
                SizedBox(height: 25),
                GetBuilder<LeadController>(
                  builder: (controller) {
                    if (controller.filteredLeads.isEmpty || controller.searchText.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: controller.filteredLeads.map((lead) {
                          return Column(
                            children: [
                              _leadTile(lead),
                              if (lead != controller.filteredLeads.last)
                                Divider(height: 20, color: Colors.grey.shade300),
                            ],
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 25),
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
                          onPressed: (){}, child: Text('Submit',style: TextStyle(color: Colors.white))),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
        );
    },
  );
}

Widget _leadTile(Lead lead) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(lead.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Row(
        children: [
          const Icon(Icons.email, size: 16, color: Colors.blue),
          const SizedBox(width: 6),
          Text(lead.email),
        ],
      ),
      const SizedBox(height: 4),
      Row(
        children: [
          const Icon(Icons.call, size: 16, color: Colors.blue),
          const SizedBox(width: 6),
          Text(lead.phone),
        ],
      ),
    ],
  );
}


class Lead {
  final String name;
  final String email;
  final String phone;

  Lead(this.name, this.email, this.phone);
}

class LeadController extends GetxController {
  List<Lead> allLeads = [
    Lead('John Doe', 'johndoe@gmail.com', '+17345085230'),
    Lead('Jane Smith', 'jane@gmail.com', '+19876543210'),
    Lead('James Bond', 'bond@mi6.uk', '+441234567890'),
  ];

  var filteredLeads = <Lead>[].obs;
  var searchText = ''.obs;

  void onSearchChanged(String? text) {
    final query = text?.trim() ?? '';
    searchText.value = query;

    filteredLeads.value = allLeads
        .where((lead) => lead.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  void addNewLead(String name) {
    // In real app: Show a dialog or redirect to new lead form
    final newLead = Lead(name, 'unknown@email.com', '+0000000000');
    allLeads.add(newLead);
    filteredLeads.insert(0, newLead);
    update();
  }
}