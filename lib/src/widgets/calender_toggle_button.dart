import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViewToggleButtons extends StatelessWidget {
  final RxString selectedView;
  final List<String> options;

  const ViewToggleButtons({
    super.key,
    required this.selectedView,
    this.options = const ['Monthly', 'Weekly'],
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedIndex = options.indexOf(selectedView.value);

      return ToggleButtons(
        isSelected: List.generate(options.length, (i) => i == selectedIndex),
        onPressed: (index) {
          selectedView.value = options[index];
        },
        borderRadius: BorderRadius.circular(10),
        selectedColor: Colors.black,
        fillColor: Colors.grey.shade100,
        borderColor: Colors.grey.shade200,
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        children: List.generate(
          options.length,
              (i) => _buildToggleChild(options[i], i == selectedIndex),
        ),
      );
    });
  }

  Widget _buildToggleChild(String label, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          const SizedBox(width: 5),
          Text(label),
        ],
      ),
    );
  }
}
