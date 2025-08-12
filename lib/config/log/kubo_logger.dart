import 'dart:developer';

import 'kubo_logger_level.dart';



class KuboLogger {
  static const _flag = 'KUBO_LOGGER';
  final String module;

  const KuboLogger(this.module);

  void error(String message, {Exception? e, StackTrace? s}) {
    log(
      '[$_flag](❌ ${KuboLoggerLevel.error.name}) $message',
      name: module,
      error: e,
      stackTrace: s,
    );
  }

  void warning(String message, {Exception? e, StackTrace? s}) {
    log(
      '[$_flag](👀 ${KuboLoggerLevel.warning.name}) $message',
      name: module,
      error: e,
      stackTrace: s,
    );
  }

  void debug(String message) {
    log('[$_flag](✌️ ${KuboLoggerLevel.debug.name}) $message', name: module);
  }
}