import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'logic.dart';

class CallView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CallLogic>(
      init: CallLogic(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 20,),
                CircleAvatar(
                  radius: 60,
                  child: Icon(Icons.person),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Emily Rose Johnson',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.mic, size: 18, color: Colors.grey),
                  ],
                ),
                const Text(
                  'Teacher',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
                const Spacer(),
                _buildCallStateText(controller),
                const SizedBox(height: 40),

                // const Spacer(),
                _buildBottomButtons(controller),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCallStateText(CallLogic controller) {
    switch (controller.callState) {
      case CallState.incoming:
        return const Text('Incoming call...', style: TextStyle(color: Colors.grey));
      case CallState.inCall:
        return const Text('Calling...', style: TextStyle(color: Colors.grey));
      case CallState.ended:
        return Text(
          'Call ended (${controller.formattedDuration})',
          style: TextStyle(fontSize: 16,color: Colors.grey),
        );
    }
  }

  Widget _buildBottomButtons(CallLogic controller) {
    switch (controller.callState) {
      case CallState.incoming:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _circleButton(
              icon: Icons.call,
              label: 'Answer',
              color: Colors.green,
              onTap: controller.answerCall,
            ),
            _circleButton(
              icon: Icons.call_end,
              label: 'Reject',
              color: Colors.red,
              onTap: controller.rejectCall,
            ),
          ],
        );
      case CallState.inCall:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _circleButton(
              icon: controller.isMuted ? Icons.mic_off : Icons.mic,
              label: 'Mute',
              color: Colors.grey.shade200,
              iconColor: Colors.black,
              onTap: controller.toggleMute,
            ),
            _circleButton(
              icon: controller.isSpeakerOn ? Icons.volume_up : Icons.volume_mute,
              label: 'Speaker',
              color: Colors.grey.shade200,
              iconColor: Colors.black,
              onTap: controller.toggleSpeaker,
            ),
            _circleButton(
              icon: Icons.call_end,
              label: '',
              color: Colors.red,
              onTap: controller.endCall,
            ),
          ],
        );
      case CallState.ended:
        return const SizedBox.shrink(); // Nothing
    }
  }

  Widget _circleButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: iconColor),
          ),
        ),
        const SizedBox(height: 6),
        if (label.isNotEmpty)
          Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
