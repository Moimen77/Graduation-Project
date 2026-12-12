class Failure {
  final String message;
  final int? statusCode;
  const Failure(this.message, {this.statusCode});
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('مفيش اتصال بالإنترنت');
}

class TimeoutFailure extends Failure {
  const TimeoutFailure() : super('الاتصال أخد وقت طويل، حاول تاني');
}

class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.statusCode});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure() : super('الجلسة انتهت، سجّل دخول تاني', statusCode: 401);
}

class UnknownFailure extends Failure {
  const UnknownFailure() : super('حصل خطأ غير متوقع');
}