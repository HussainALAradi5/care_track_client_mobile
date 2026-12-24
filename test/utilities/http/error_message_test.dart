import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:care_track_client_mobile/constants/texts/server_error_texts.dart';
import 'package:care_track_client_mobile/l10n/texts.dart';
import 'package:care_track_client_mobile/models/common/user_facing_error.dart';
import 'package:care_track_client_mobile/utilities/http/error_message.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _api(String code, [String message = 'Server text']) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(requestOptions: options, statusCode: 409, data: {'code': code, 'message': message}),
  );
}

void main() {
  test('prefers friendly text for a known code, else the server message', () {
    expect(errorMessageOf(_api('CANCELLATION_WINDOW_CLOSED')), CommonTexts.errorCodes['CANCELLATION_WINDOW_CLOSED']);
    expect(errorMessageOf(_api('SOMETHING_NEW', 'Explained by server')), 'Explained by server');
  });

  test('has words for the rarer codes, and never English words in Arabic', () {
    expect(errorMessageOf(_api('ACCOUNT_NOT_FOUND')), 'Account not found.');
    addTearDown(() => useTexts(const Locale('en')));
    useTexts(const Locale('ar'));
    expect(errorMessageOf(_api('ACCOUNT_NOT_FOUND')), ServerErrorTexts.messages['ACCOUNT_NOT_FOUND']);
    expect(errorMessageOf(_api('SOMETHING_NEW')), CommonTexts.genericError);
  });

  test('too many requests says how long to wait', () {
    DioException tooMany(String? wait) {
      final options = RequestOptions(path: '/x');
      return DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: 429,
          data: {'code': 'RATE_LIMITED', 'message': 'Server text'},
          headers: Headers.fromMap({
            if (wait != null) 'Retry-After': [wait],
          }),
        ),
      );
    }

    expect(errorMessageOf(tooMany('20')), 'Too many requests. Try again in 20 seconds.');
    expect(errorMessageOf(tooMany('1')), 'Too many requests. Try again in 1 second.');
    expect(errorMessageOf(tooMany(null)), 'Too many requests. Try again in a moment.');
    expect(retryAfterSecondsOf(_api('VERSION_CONFLICT')), isNull);
  });

  test('a sign-in without an account is told to finish signing up first', () {
    expect(errorMessageOf(_api('SIGN_UP_REQUIRED')), CommonTexts.errorCodes['SIGN_UP_REQUIRED']);
    expect(CommonTexts.errorCodes['SIGN_UP_REQUIRED'], contains('Finish signing up'));
  });

  test('connection failures read as offline, user-facing errors pass through, others are generic', () {
    final offline = DioException(
      requestOptions: RequestOptions(path: '/x'),
      type: DioExceptionType.connectionError,
    );
    expect(errorMessageOf(offline), CommonTexts.offline);
    expect(errorMessageOf(const UserFacingError('Pick another time')), 'Pick another time');
    expect(errorMessageOf(StateError('boom')), CommonTexts.genericError);
  });
}
