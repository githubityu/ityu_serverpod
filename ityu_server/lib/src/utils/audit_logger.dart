// lib/src/utils/audit_logger.dart

import 'dart:io';
import 'package:serverpod/protocol.dart';
import 'package:serverpod/server.dart';

extension SessionLogExtension on Session {
  void logEvent(String message, {LogLevel level = LogLevel.info, Object? error, StackTrace? st}) {

    // 1. 依然保留系统内部记录，确保 Insights 可见
    log(message, level: level, exception: error, stackTrace: st);

    // 2. 仅开发环境打印带颜色的终端日志
    if (serverpod.runMode == 'development') {
      final time = DateTime.now().toLocal().toString().split(' ').last.substring(0, 8);

      // 颜色配置
      final color = switch (level) {
        LogLevel.error => '\x1B[31m',   // 红
        LogLevel.warning => '\x1B[33m', // 黄
        LogLevel.info => '\x1B[32m',    // 绿
        _ => '\x1B[37m',                // 白
      };
      final reset = '\x1B[0m';

      stdout.writeln('[$time] $color${level.name.toUpperCase().padRight(7)}$reset | $message');

      if (error != null) {
        stdout.writeln('$color   └─ Error: $error$reset');
        // 如果是错误级别且有堆栈，打印前 3 行最关键的堆栈
        if (st != null && level == LogLevel.error) {
          stdout.writeln('$color   └─ Trace: ${st.toString().split('\n').take(3).join('\n           ')}$reset');
        }
      }
    }
  }
}