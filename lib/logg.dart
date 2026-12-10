import 'package:logger/logger.dart';
import 'package:flutter/material.dart';

// Логирование событий различного уровня
// Автор создания: 1
// Дата создания: 10-12-2026

mixin Logg<T extends StatefulWidget> on State<T> {
  var log = Logger();

  // Форматирование сообщений
  String _format(String event, String details) {
    return '[$T]: $event — $details';
  }

  @override
  void initState() {
    super.initState();
    logInfo('Создание', 'Компонент создан');
  }

  @override
  void dispose() {
    logInfo('Уничтожение', 'Компонент уничтожен');
    super.dispose();
  }

  // Лог уровня debug
  void logDebug(String event, String details) {
    log.d(_format(event, details));
  }

  // Лог уровня info
  void logInfo(String event, String details) {
    log.i(_format(event, details));
  }

  // Лог уровня error
  void logError(String event, String details, Object error) {
    log.d(_format(event, details), error: error);
  }
}
