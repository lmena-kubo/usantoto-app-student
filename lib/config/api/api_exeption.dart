
class ApiException implements Exception {
  final int? statusCode;
  final bool? status;
  final int? kuboCode;
  final String? kuboMessage;
  final String message;

  ApiException({
    required this.message,
    this.statusCode,
    this.kuboCode,
    this.status,
    this.kuboMessage,
  });

  factory ApiException.fromJson(Map<String, dynamic> json) {
    return ApiException(
      message: json['message'],
      kuboMessage: json['message'],
      status: json['status'],
      kuboCode: json['code'],
    );
  }

  @override
  String toString() {
    return 'ApiException: $statusCode, $kuboCode, $kuboMessage, $message';
  }
}

class UnauthorizedException extends ApiException {
  UnauthorizedException({required super.message, required super.kuboMessage})
      : super(status: false, statusCode: 401, kuboCode: 102);
}

class UnknownException extends ApiException {
  UnknownException({
    required super.message,
    super.kuboCode,
    super.status,
    super.statusCode,
    super.kuboMessage,
  });
}