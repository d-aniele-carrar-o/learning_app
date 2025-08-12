abstract class ILoggingService {
  void debug(String message, [Object? error, StackTrace? stackTrace]);
  void info(String message, [Object? error, StackTrace? stackTrace]);
  void warning(String message, [Object? error, StackTrace? stackTrace]);
  void error(String message, [Object? error, StackTrace? stackTrace]);
}

class LoggingService implements ILoggingService {
  @override
  void debug(String message, [Object? error, StackTrace? stackTrace]) {
    print('[DEBUG] $message${error != null ? ' - $error' : ''}');
  }

  @override
  void info(String message, [Object? error, StackTrace? stackTrace]) {
    print('[INFO] $message${error != null ? ' - $error' : ''}');
  }

  @override
  void warning(String message, [Object? error, StackTrace? stackTrace]) {
    print('[WARNING] $message${error != null ? ' - $error' : ''}');
  }

  @override
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    print('[ERROR] $message${error != null ? ' - $error' : ''}');
    if (stackTrace != null) print(stackTrace);
  }
}