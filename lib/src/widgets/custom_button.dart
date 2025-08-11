import 'package:flutter/material.dart';
import '../utils/constants.dart';

// class CustomButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   const CustomButton({
//     super.key,
//     required this.text,
//     this.onPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: mQ.width * 0.92,
//       height: mQ.height * 0.06,
//       decoration: BoxDecoration(
//         color: primaryColor,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           // elevation: 8,
//           // shadowColor: Colors.black,
//           backgroundColor: primaryColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         child: Text(
//           text,
//           style: TextStyle(
//             fontSize: mQ.height * 0.022,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }
// }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const CustomButton({
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: mQ.width * 0.92,
      height: mQ.height * 0.06,
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: isLoading
            ? const SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
            : Text(
          text,
          style:  TextStyle( fontSize: mQ.height * 0.022,
            color: Colors.white,),
        ),
      ),
    );
  }
}
