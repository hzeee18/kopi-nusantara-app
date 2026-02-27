import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'logger.dart';
import 'console_logger.dart';

/// Logger no-op untuk production build — semua method tidak melakukan apa-apa
/// sehingga tidak ada overhead samsek saat kReleaseMode = true
class NoOpLogger implements Logger {
  const NoOpLogger();

  @override void v(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void d(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void i(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void w(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void e(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void c(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void p(String m, {Map<String, dynamic>? data, Duration? duration}) {}
  @override void log(LogLevel level, String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void setLogLevel(LogLevel level) {}
  @override LogLevel getLogLevel() => LogLevel.critical;
  @override Logger child(String tag) => this;
}

final loggerProvider = Provider<Logger>((ref) {
  if (kReleaseMode) return const NoOpLogger();

  return ConsoleLogger(
    logLevel: LogLevel.debug,
    includeTimestamp: true,
    includeLogLevel: true,
  );
});

final taggedLoggerProvider = Provider.family<Logger, String>((ref, tag) {
  if (kReleaseMode) return const NoOpLogger();

  final rootLogger = ref.watch(loggerProvider);
  return rootLogger.child(tag);
});

extension LoggerPerformanceExtension on Logger {
  T timeSync<T>(
    String operationName,
    T Function() operation, {
    Map<String, dynamic>? data,
  }) {
    final stopwatch = Stopwatch()..start();
    try {
      return operation();
    } finally {
      stopwatch.stop();
      p('$operationName completed', data: data, duration: stopwatch.elapsed);
    }
  }

  Future<T> timeAsync<T>(
    String operationName,
    Future<T> Function() operation, {
    Map<String, dynamic>? data,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      return await operation();
    } finally {
      stopwatch.stop();
      p('$operationName completed', data: data, duration: stopwatch.elapsed);
    }
  }
}

mixin LoggerMixin {
  Logger get logger => ConsoleLogger(tag: runtimeType.toString());

  void logVerbose(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.v(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logDebug(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.d(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logInfo(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.i(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logWarning(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.w(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logError(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.e(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logCritical(
    String message, {
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.c(message, data: data, error: error, stackTrace: stackTrace);
  }

  void logPerformance(
    String message, {
    Map<String, dynamic>? data,
    Duration? duration,
  }) {
    logger.p(message, data: data, duration: duration);
  }
}

mixin WidgetLoggerMixin on ConsumerStatefulWidget {
  String get logTag => runtimeType.toString();
}

mixin LoggerStateMixin<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  late final Logger logger;

  @override
  void initState() {
    super.initState();
    if (widget is WidgetLoggerMixin) {
      final tag = (widget as WidgetLoggerMixin).logTag;
      logger = ref.read(taggedLoggerProvider(tag));
    } else {
      logger = ref.read(taggedLoggerProvider(widget.runtimeType.toString()));
    }
    logger.d('${widget.runtimeType} initialized');
  }

  @override
  void dispose() {
    logger.d('${widget.runtimeType} disposed');
    super.dispose();
  }
}