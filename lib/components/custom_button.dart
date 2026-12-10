// Универсальная кнопка проекта
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

class CustomButton extends StatefulWidget {
  final String text; // Текст
  final VoidCallback? onTap; // Обработка нажатия
  final double width; // Ширина

  const CustomButton({super.key, required this.text, this.onTap, required this.width});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> with Logg<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на кнопку');
        widget.onTap?.call();
      },
      child: Container(
        width: widget.width.fw,
        padding: po(t: 18.fh, b: 19.fh),
        decoration: BoxDecoration(gradient: main_gradient, borderRadius: BorderRadius.circular(100.r)),
        child: Center(child: Text(widget.text, style: poppind_bold)),
      ),
    );
  }
}
