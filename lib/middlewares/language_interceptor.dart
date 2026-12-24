import 'package:dio/dio.dart';

import '../l10n/texts.dart';

/// Asks for the names of hospitals, treatments and the like in the language of the app, not of the phone.
class LanguageInterceptor extends Interceptor {
  static const header = 'Accept-Language';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[header] = texts.localeName;
    handler.next(options);
  }
}
