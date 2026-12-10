// Универсальная карточка
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';

class CustomCard extends StatefulWidget {
  final String title; // Заголовок
  final String text; // Основной текст
  final String image; // Путь к картинке
  final String icon; // Путь к иконке
  final VoidCallback? onTap; // Обработка нажатия

  const CustomCard({super.key, required this.title, required this.text, required this.image, required this.icon, this.onTap});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> with Logg<CustomCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: po(t: 30.fh, b: 19.fh, r: 24.fw, l: 22.fw),
      decoration: BoxDecoration(gradient: main_gradient, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: caption2_2.copyWith(letterSpacing: 12 * -0.3 / 100, color: r_white, height: 1),
              ),
              SizedBox(height: 14.fh),
              Text(
                widget.text,
                style: caption2_1.copyWith(fontSize: 10.fh, height: 1, letterSpacing: 10 * -0.3 / 100, color: r_white),
              ),
              SizedBox(height: 42.fh),
              GestureDetector(
                onTap: () {
                  logInfo('Нажатие', 'Произошло нажатие на иконку');
                  widget.onTap?.call();
                },
                child: SvgPicture.asset(widget.icon, width: 9.33.fw, height: 14.fh),
              ),
            ],
          ),
          Image.asset(widget.image),
        ],
      ),
    );
  }
}
