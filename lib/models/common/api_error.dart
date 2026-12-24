import 'dart:convert';

/// Server ApiError body: a stable machine code plus a human message.
class ApiError {
  const ApiError({required this.code, required this.message, this.reasons = const []});

  final String code;
  final String message;

  /// What the details name, such as the refused medicines.
  final List<String> reasons;

  /// [answer] is the parsed body, or its bytes when the request asked for a file.
  static ApiError? tryParse(Object? answer) {
    final body = answer is List<int> ? _parsed(answer) : answer;
    if (body is! Map<String, dynamic> || body['code'] is! String) return null;
    return ApiError(
      code: body['code'] as String,
      message: (body['message'] as String?) ?? '',
      reasons: [
        if (body['details'] case final List<dynamic> details)
          for (final detail in details)
            if (detail case {'reason': final String reason}) reason,
      ],
    );
  }

  static Object? _parsed(List<int> bytes) {
    try {
      return jsonDecode(utf8.decode(bytes));
    } on FormatException {
      return null;
    }
  }
}
