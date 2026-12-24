import 'package:dio/dio.dart';

import '../constants/error_codes.dart';
import '../utilities/guardians/acting_path.dart';
import '../utilities/http/error_message.dart';

/// Says which child a call is for while the person looks after one, and tells when the server no longer allows it.
class ActingInterceptor extends Interceptor {
  ActingInterceptor(this._childId, this._onRefused);

  static const header = 'X-Acting-For';

  final String? Function() _childId;
  final void Function() _onRefused;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final childId = _childId();
    if (childId != null && isForPatient(options.path, options.method)) options.headers[header] = childId;
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (apiErrorCodeOf(err) == ErrorCodes.actingNotAllowed) _onRefused();
    handler.next(err);
  }
}
