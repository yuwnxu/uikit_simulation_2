// Универсальное нижнее окно
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';

class CustomSheet extends StatefulWidget {
  final List<String> items; // Список пунктов
  final String current; // Выбранный пункт
  final ValueChanged<String> onTap; // Обработка нажатия

  const CustomSheet({super.key, required this.items, required this.current, required this.onTap});

  @override
  State<CustomSheet> createState() => _CustomSheetState();
}

class _CustomSheetState extends State<CustomSheet> with Logg<CustomSheet> {
  // Создание виджета для одного пункта окна
  Widget item(String item) {
    return ListTile(
      title: Text(item, style: poppind_reg.copyWith(color: item == widget.current ? pink : black)),
      onTap: () {
        logInfo('Нажатие', 'Выбран пункт: $item');
        widget.onTap(item);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: r_white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      child: ListView.builder(shrinkWrap: true, itemCount: widget.items.length, itemBuilder: (context, index) => item(widget.items[index])),
    );
  }
}
