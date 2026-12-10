// Универсальный индикатор страниц
// Автор создания: 1
// Дата создания: 10-12-2026

import 'package:flutter/material.dart';
import 'package:uikit_2/uikit_2.dart';
import 'package:vize/vize.dart';
import 'package:expandable_page_view/expandable_page_view.dart';

class CustomPagination extends StatefulWidget {
  final List<Widget> pages; // Список страниц
  final VoidCallback? onFinish; // Обработка при нажатии

  const CustomPagination({super.key, required this.pages, this.onFinish});

  @override
  State<CustomPagination> createState() => _CustomPaginationState();
}

class _CustomPaginationState extends State<CustomPagination> with Logg<CustomPagination> {
  final PageController controller = PageController(); // Контроллер страниц
  int current = 0; // Текущая страница

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Создание виджета для отображения одного пункта индикатора
  Widget _dot(int index) {
    return Container(
      height: 10.fh,
      width: 10.fw,
      decoration: BoxDecoration(shape: BoxShape.circle, color: index == current ? pink : pink.withOpacity(0.35)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpandablePageView(
          controller: controller,
          children: widget.pages,
          onPageChanged: (index) {
            logInfo('Свайп', 'Произошел на свайп на другую страницу');
            setState(() {
              current == index;
            });
          },
        ),
        Center(
          child: current == 2
              ? CustomButton(
                  text: 'Start!',
                  width: 210,
                  onTap: () {
                    widget.onFinish?.call();
                  },
                )
              : GestureDetector(
                  onTap: () {
                    logInfo('Нажатие', 'Произошло нажатие на кнопку Skip');
                    controller.jumpToPage(2);
                  },
                  child: Text('Skip', style: poppind_reg.copyWith(color: pink)),
                ),
        ),
        SizedBox(height: 10.fh),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _dot(0),
            SizedBox(width: 10.fw),
            _dot(1),
            SizedBox(width: 10.fw),
            _dot(2),
          ],
        ),
      ],
    );
  }
}
