class Failure implements Exception {
  Failure({
    required this.code,
    this.message,
    this.statusCode,
    this.type = FailureType.unknown,
    this.domain,
  });
  final String code;
  final String? message;
  final int? statusCode;
  final FailureType type;
  final String? domain;
}

enum FailureType {
  network,
  server,
  timeout,
  unauthorized,
  badRequest,
  unknown,
}
