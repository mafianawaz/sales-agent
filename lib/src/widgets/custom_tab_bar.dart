import 'package:flutter/material.dart';
import 'package:sales_agent/src/utils/constants.dart';

class CustomTabSwitcher extends StatefulWidget {
  final Function(int) onTabSelected;
  final int selectedIndex;

  CustomTabSwitcher({required this.selectedIndex, required this.onTabSelected});

  @override
  _CustomTabSwitcherState createState() => _CustomTabSwitcherState();
}

class _CustomTabSwitcherState extends State<CustomTabSwitcher> {
  final List<String> tabs = ["All", "Due for today", "Overdue"];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(tabs.length, (index) {
        final bool isSelected = index == widget.selectedIndex;
        return GestureDetector(
          onTap: () => widget.onTabSelected(index),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: isSelected ? primaryColor : Colors.transparent,
              border: Border.all(color: isSelected ? primaryColor : Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              tabs[index],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }),
    );
  }
}
