// Универсальный выпадающий список
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:uikit_2/uikit_2.dart';

class CustomSelect extends StatefulWidget {
  final List<String> items; // Список пунктов
  final String current; // Выбранный пункт
  final ValueChanged<String> onTap; // Обработка нажатия
  final String title;

  const CustomSelect({super.key, required this.items, required this.current, required this.onTap, required this.title});

  @override
  State<CustomSelect> createState() => _CustomSelectState();
}

class _CustomSelectState extends State<CustomSelect> with Logg<CustomSelect> {
  // Виджет для отображения нижнего выпадающего окна
  void _openSheet() {
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomSheet(items: widget.items, current: widget.current, onTap: widget.onTap),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на селект');
        _openSheet();
      },
      child: Container(),
    );
  }
}
