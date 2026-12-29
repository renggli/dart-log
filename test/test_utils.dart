import 'package:checks/checks.dart';
import 'package:log/log.dart';

/// Extension on [Subject] of [Record] providing domain-specific checks.
extension RecordChecks on Subject<Record> {
  /// Extracts the log level.
  Subject<Level> get level => has('level', (r) => r.level);

  /// Extracts the log message.
  Subject<String> get message => has('message', (r) => r.message);

  /// Extracts the logger instance.
  Subject<Logger> get logger => has('logger', (r) => r.logger);

  /// Extracts the timestamp.
  Subject<DateTime> get created => has('created', (r) => r.created);

  /// Extracts the error object.
  Subject<Object?> get error => has('error', (r) => r.error);

  /// Extracts the stack trace.
  Subject<StackTrace?> get stackTrace => has('stackTrace', (r) => r.stackTrace);
}

/// A condition for matching a [Record] within collections.
Condition<Record> isRecord({Level? level, String? message}) {
  final subject = Condition.it<Record>();
  if (level != null) subject.level.equals(level);
  if (message != null) subject.message.equals(message);
  return subject;
}
