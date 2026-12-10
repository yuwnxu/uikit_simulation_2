// Универсальная кнопка выхода
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

class CustomLogout extends StatefulWidget {
  final String text; // Текст
  final VoidCallback? onTap; // Обработка нажатия

  const CustomLogout({super.key, required this.text, this.onTap});

  @override
  State<CustomLogout> createState() => _CustomLogoutState();
}

class _CustomLogoutState extends State<CustomLogout> with Logg<CustomLogout> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на кнопку выхода');
        widget.onTap?.call();
      },
      child: Row(
        children: [
          Container(
            width: 18.fw,
            height: 18.fh,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(1.r),
              border: Border.all(width: 1, color: pink),
            ),
            child: Transform.translate(
              offset: Offset(2, 0),
              child: Icon(Icons.arrow_back_rounded, color: pink, size: 16),
            ),
          ),
          SizedBox(width: 18.fw),
          Text(
            widget.text,
            style: poppind_reg.copyWith(fontSize: 16.fh, letterSpacing: 16 * -0.3 / 100),
          ),
        ],
      ),
    );
  }
}
