import 'package:flutter/material.dart';

class IncomingCallWidget extends StatelessWidget {
  final String name;
  final String phoneNumber;
  final String avatarUrl; // use Network or Asset path
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingCallWidget({
    Key? key,
    required this.name,
    required this.phoneNumber,
    required this.avatarUrl,
    required this.onAccept,
    required this.onReject,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 35,
            child: Image.asset(avatarUrl), // or use AssetImage
          ),
          const SizedBox(width: 10),

          // Name and Number
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  phoneNumber,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          // Red (Reject) Button
          GestureDetector(
            onTap: onReject,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
              ),
              child: const Icon(Icons.call_end, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 8),

          // Green (Accept) Button
          GestureDetector(
            onTap: onAccept,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
              child: const Icon(Icons.call, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
