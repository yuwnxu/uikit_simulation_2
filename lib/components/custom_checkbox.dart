// Универсальный чекбокс
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

class CustomCheckbox extends StatefulWidget {
  final bool isChecked; // Флаг: заполнен ли чекбокс

  const CustomCheckbox({super.key, required this.isChecked});

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> with Logg<CustomCheckbox> {
  late bool _isChecked; // Флаг: заполнен ли чекбокс

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на чекбокс');
        setState(() {
          _isChecked = !_isChecked;
        });
      },
      child: Container(
        width: 14.fw,
        height: 14.fh,
        padding: pa(3),
        decoration: BoxDecoration(
          border: Border.all(color: pink, width: 1),
          borderRadius: BorderRadius.circular(1.r),
        ),
        child: _isChecked ? Center(child: SvgPicture.asset('assets/Checkmark.svg')) : null,
      ),
    );
  }
}
