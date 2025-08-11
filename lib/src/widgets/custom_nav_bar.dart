import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/calender/view.dart';
import 'package:sales_agent/src/modules/call_analytics/view.dart';
import 'package:sales_agent/src/modules/dashboard/view.dart';
import 'package:sales_agent/src/utils/constants.dart';
import '../modules/leads/view.dart';

class NavController extends GetxController {
  var selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}

class CustomBottomNavBarView extends StatelessWidget {
   CustomBottomNavBarView({super.key});

  final List<Widget> pages =  [
    DashboardView(),
    LeadsView(),
    CallAnalyticsView(),
    CalenderView(),
    Center(child: Text("Messages Screen", style: TextStyle(fontSize: 22))),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavController());

    return Scaffold(
      body: Obx(() => pages[controller.selectedIndex.value]),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}

// Custom Bottom Navigation Bar
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavController>();

    final List<String> icons = [
      dashboard,
      leadDetails,
      analytics,
      calendar,
      mail,
    ];

    return Obx(() {
      return Container(
        height: 65,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Blue indicator bar aligned with tab
            Row(
              children: List.generate(icons.length, (index) {
                final isSelected = controller.selectedIndex.value == index;
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 3,
                    color: isSelected ? primaryColor : Colors.transparent,
                  ),
                );
              }),
            ),
            // Icon Row
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(icons.length, (index) {
                  final isSelected = controller.selectedIndex.value == index;
                  return GestureDetector(
                    onTap: () => controller.changeTab(index),
                    child: Image.asset(
                      icons[index],
                      width: 28,
                      height: 28,
                      color: isSelected ? primaryColor : Colors.grey,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      );
    });
  }
}