class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection']);
}

class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException([this.message = 'Server error', this.statusCode]);
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException([this.message = 'Request timed out']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache error']);
}

class ParseException implements Exception {
  final String message;
  const ParseException([this.message = 'Parse error']);
}

class AuthException implements Exception {
  final String message;
  const AuthException([this.message = 'Auth error']);
}
