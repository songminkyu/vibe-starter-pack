import 'package:logger/logger.dart' as log;
import 'package:flutter/foundation.dart';

/// 로거 유틸리티
/// 
/// 앱 전체에서 사용할 로깅 시스템
class Logger {
  Logger._();

  static final _logger = _createLogger();

  static log.Logger _createLogger() {
    return log.Logger(
      printer: log.PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 80,
        colors: true,
        printEmojis: true,
        dateTimeFormat: log.DateTimeFormat.onlyTimeAndSinceStart,
      ),
      level: kDebugMode ? log.Level.trace : log.Level.info,
      filter: kDebugMode ? null : log.ProductionFilter(),
    );
  }

  /// 디버그 로그
  static void debug(String message, {dynamic data}) {
    _logger.t(message, error: data);
  }

  /// 정보 로그
  static void info(String message, {dynamic data}) {
    _logger.i(message, error: data);
  }

  /// 경고 로그
  static void warning(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// 에러 로그
  static void error(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// 치명적 에러 로그
  static void fatal(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }
}