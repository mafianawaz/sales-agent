import 'dart:async';
import 'package:get/get.dart';

enum CallState { incoming, inCall, ended }

class CallLogic extends GetxController {
  CallState callState = CallState.incoming;
  Duration callDuration = Duration.zero;
  bool isMuted = false;
  bool isSpeakerOn = false;

  Timer? _timer;

  void answerCall() {
    callState = CallState.inCall;
    update();
    _startTimer();
  }

  void rejectCall() {
    callState = CallState.ended;
    stopCall();
    update();
  }

  void endCall() {
    callState = CallState.ended;
    stopCall();
    update();
  }

  void toggleMute() {
    isMuted = !isMuted;
    update();
  }

  void toggleSpeaker() {
    isSpeakerOn = !isSpeakerOn;
    update();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      callDuration += Duration(seconds: 1);
      update();
    });
  }

  void stopCall() {
    _timer?.cancel();
    update();
  }

  String get formattedDuration {
    final minutes = callDuration.inMinutes.toString().padLeft(2, '0');
    final seconds = (callDuration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
