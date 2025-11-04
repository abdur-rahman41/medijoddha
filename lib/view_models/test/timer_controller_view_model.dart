import 'dart:async';

import 'package:flutter/material.dart';

class TimerControllerViewModel extends ChangeNotifier{

  Duration remaining = const Duration(seconds: 0);
  Timer? _timer;

  void countdownController(int totalSeconds) {
    remaining = Duration(seconds: totalSeconds);
  }

  void start(VoidCallback submitFuction) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remaining.inSeconds > 0) {
        remaining -= const Duration(seconds: 1);
        notifyListeners();
      } else {
        _timer?.cancel();
        submitFuction();
      }
    });
  }
   
  void cancel(){
    if(_timer!.isActive){
      _timer!.cancel();
    }
  }


  String get formattedTime {
    String h = remaining.inHours.toString().padLeft(2, '0');
    String m = (remaining.inMinutes % 60).toString().padLeft(2, '0');
    String s = (remaining.inSeconds % 60).toString().padLeft(2, '0');
    return "$h:$m:$s";
  }

  void disposeTimer() {
    _timer?.cancel();
  }
  
}