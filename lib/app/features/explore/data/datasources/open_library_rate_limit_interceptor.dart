import 'package:dio/dio.dart';

//Interceptor Open Library’ye özel 350 ms sınırı uyguladığı için explore/data/datasources altında durması uygun.
class OpenLibraryRateLimitInterceptor extends Interceptor {
  static const _minimumInterval = Duration(milliseconds: 350);
  static DateTime? _lastRequestAt;
  static Future<void> _queue = Future<void>.value();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _queue = _queue.then((_) async {
      final now = DateTime.now();
      final last = _lastRequestAt;
      if (last != null) {
        final wait = _minimumInterval - now.difference(last);
        if (wait > Duration.zero) await Future<void>.delayed(wait);
      }
      _lastRequestAt = DateTime.now();
      handler.next(options);
    });
  }
}
