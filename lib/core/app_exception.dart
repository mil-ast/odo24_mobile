class const AppException(final String message, {final String? details}) implements Exception {}

class const AppNetworkException(final String key, final String message, {final String? details, final int? statusCode})
    implements Exception {
  @override
  String toString() {
    var result = '[$key] $message';
    if (details != null) {
      result += '\n$details';
    }
    return result;
  }
}
