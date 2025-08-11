import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/call/twilio_call/logic.dart';

// class DialPad extends StatelessWidget {
//   final controller = Get.find<TwilioController>();
//
//   final List<String> buttons = [
//     '1','2','3',
//     '4','5','6',
//     '7','8','9',
//     '*','0','+',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Wrap(
//       spacing: 25,
//       runSpacing: 20,
//       children: buttons.map((digit) {
//         return GestureDetector(
//           onTap: () => controller.addDigit(digit),
//           child: Container(
//             width: 70,
//             height: 70,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: Colors.grey),
//             ),
//             child: Center(
//               child: Text(
//                 digit,
//                 style: TextStyle(fontSize: 24),
//               ),
//             ),
//           ),
//         );
//       }).toList()
//         ..addAll([
//           // Green call button
//           GestureDetector(
//             onTap: controller.makeCall,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 50),
//               child: Container(
//                 width: 70,
//                 height: 70,
//                 decoration: BoxDecoration(
//                   color: Colors.green,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(Icons.phone, color: Colors.white),
//               ),
//             ),
//           ),
//           // Clear button
//           GestureDetector(
//             onTap: controller.removeLastDigit,
//             onLongPress: controller.clearNumber,
//             child: Padding(
//               padding: const EdgeInsets.only(right: 50),
//               child: Container(
//                 width: 70,
//                 height: 70,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade300,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(Icons.backspace_outlined),
//               ),
//             ),
//           )
//         ]),
//     );
//   }
// }
class DialPad extends StatelessWidget {
  final controller = Get.find<TwilioController>();

  final List<String> buttons = [
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    '*', '0', '+',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Digits grid
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 55,
          children: buttons.map((digit) {
            return _buildDialButton(
              label: digit,
              onTap: () => controller.addDigit(digit),
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        // Call & Clear centered row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIconButton(
              icon: Icons.phone,
              color: Colors.green,
              onTap: controller.makeCall,
            ),
            const SizedBox(width: 50), // space between them
            _buildIconButton(
              icon: Icons.backspace_outlined,
              color: Colors.grey.shade300,
              iconColor: Colors.black,
              onTap: controller.removeLastDigit,
              onLongPress: controller.clearNumber,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDialButton({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(fontSize: 26),
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required Color color,
    Color iconColor = Colors.white,
    required VoidCallback onTap,
    VoidCallback? onLongPress,
  }) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor),
      ),
    );
  }
}
