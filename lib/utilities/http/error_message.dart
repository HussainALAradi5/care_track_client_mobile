import 'package:dio/dio.dart';

import '../../utilities/text/isolate.dart';
import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/server_error_texts.dart';
import '../../l10n/texts.dart';
import '../../models/common/api_error.dart';
import '../../models/common/user_facing_error.dart';

/// The server's machine code in a failed call, when it sent one.
String? apiErrorCodeOf(Object? error) => error is DioException ? ApiError.tryParse(error.response?.data)?.code : null;

/// No connection to the server, so nothing was changed there.
bool isOffline(Object? error) =>
    error is DioException &&
    (error.type == DioExceptionType.connectionError || error.type == DioExceptionType.connectionTimeout);

/// The server refused this person (403).
bool isForbidden(Object? error) => error is DioException && error.response?.statusCode == 403;

/// How long the server asks to wait after too many requests (429), or null for any other failure.
int? retryAfterSecondsOf(Object? error) {
  if (error is! DioException || error.response?.statusCode != 429) return null;
  final seconds = int.tryParse(error.response?.headers.value('retry-after') ?? '');
  return seconds != null && seconds > 0 ? seconds : null;
}

/// The sentence for a bare server code, for answers that carry no message of their own.
String messageForCode(String code) =>
    CommonTexts.errorCodes[code] ?? ServerErrorTexts.messages[code] ?? CommonTexts.genericError;

/// A newer server may know a code this app does not; its own words are English.
String _serverWords(ApiError api) =>
    api.message.isEmpty || texts.localeName == 'ar' ? CommonTexts.genericError : api.message;

/// A sentence a person can act on: mapped code text, then the server message, then a generic fallback.
String errorMessageOf(Object? error) {
  if (error is UserFacingError) return error.message;
  if (isOffline(error)) return CommonTexts.offline;
  final wait = retryAfterSecondsOf(error);
  if (wait != null) return CommonTexts.tooManyRequests(wait);
  if (error is DioException) {
    final api = ApiError.tryParse(error.response?.data);
    if (api != null) {
      final text = CommonTexts.errorCodes[api.code] ?? ServerErrorTexts.messages[api.code] ?? _serverWords(api);
      // Which medicines it is about: the screen may still show their old kind.
      final isNamed = api.code == ErrorCodes.medicineControlled && api.reasons.isNotEmpty;
      return isNamed ? '${api.reasons.join(listSeparator)}: $text' : text;
    }
  }
  return CommonTexts.genericError;
}
