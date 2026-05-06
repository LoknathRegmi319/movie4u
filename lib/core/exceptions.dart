class AppException implements Exception {
  final String message;
  AppException(this.message);
}

class NetworkException extends AppException {
  NetworkException() : super('Internet connection chaina. Check garnu.');
}

class ServerException extends AppException {
  ServerException() : super('Server error aayo. Kei beri paachi try garnu.');
}

class NotFoundException extends AppException {
  NotFoundException() : super('Content fेला parena.');
}
