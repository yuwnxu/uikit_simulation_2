// Универсальное текстовое поле проекта
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

// Состояние поля
enum InputState { normal }

class CustomInput extends StatefulWidget {
  final double width; // Ширина
  final InputState state; // Состояние поля
  final TextEditingController? controller; // Контроллер текста
  final String hint; // Текст-подсказка

  const CustomInput({super.key, required this.width, required this.state, this.controller, required this.hint});

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> with Logg<CustomInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: widget.controller,
          style: poppind_reg,
          decoration: InputDecoration.collapsed(hintText: widget.hint, hintStyle: poppind_reg),
          onTap: () {
            logInfo('Нажатие', 'Произошло нажатие на текcтовое поле');
          },
        ),
        SizedBox(height: 8.fh),
        Container(
          width: widget.width.fw,
          height: 1.fh,
          decoration: BoxDecoration(gradient: main_gradient, borderRadius: BorderRadius.circular(1.r)),
        ),
      ],
    );
  }
}
