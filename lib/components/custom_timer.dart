// Универсальный таймер
// Автор создания: 1
// Дата создания: 10-12-2026

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

class CustomTimer extends StatefulWidget {
  final bool isRunning; // Флаг: включен ли таймер

  const CustomTimer({super.key, required this.isRunning});

  @override
  State<CustomTimer> createState() => _CustomTimerState();
}

class _CustomTimerState extends State<CustomTimer> with Logg<CustomTimer> {
  Timer? timer; // Объект таймера
  int seconds = 0; // Секунды

  @override
  void initState() {
    super.initState();
    if (widget.isRunning) updateTimer();
  }

  @override
  void didUpdateWidget(CustomTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning != oldWidget.isRunning) updateTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // Включение или выключение таймера
  void updateTimer() {
    if (widget.isRunning) {
      timer = Timer.periodic(Duration(seconds: 1), (_) {
        setState(() {
          seconds++;
        });
      });
    } else {
      timer?.cancel();
      seconds = 0;
    }
  }

  // Отображение времени в формате мм:сс
  String time() {
    var minute = (seconds ~/ 60).toString().padLeft(2, '0');
    var second = (seconds % 60).toString().padLeft(2, '0');
    return '$minute:$second';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 295.fh,
      padding: po(t: 7.fh, b: 15.82.fh),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), gradient: main_gradient),
      child: Column(
        children: [
          Text(
            'Timer',
            style: poppind_reg.copyWith(height: 1, letterSpacing: 12 * 0.3 / 100, color: r_white),
          ),
          SizedBox(height: 14.fh),
          Text(
            time(),
            style: poppind_bold.copyWith(fontSize: 30.fh, height: 1, letterSpacing: 12 * 0.3 / 100),
          ),
        ],
      ),
    );
  }
}
