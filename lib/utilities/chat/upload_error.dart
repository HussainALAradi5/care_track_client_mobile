import '../../constants/chat_constants.dart';
import '../../constants/error_codes.dart';
import '../../constants/texts/chat_texts.dart';
import '../../constants/texts/common_texts.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/files/picked_attachment.dart';
import '../http/error_message.dart';
import 'attachment_files.dart';

/// Why [file] cannot be added, known before uploading it; null when only the server can tell.
UserFacingError? refusalOf(PickedAttachment file) {
  if (contentTypeOfFile(file.name) == ChatConstants.fallbackContentType) {
    return UserFacingError(messageForCode(ErrorCodes.mediaTypeInvalid));
  }
  final size = file.size;
  final fits = size == null || (size > 0 && size <= ChatConstants.maxFileBytes);
  return fits ? null : UserFacingError(messageForCode(ErrorCodes.mediaSizeInvalid));
}

/// Why one file was not added, when this app or a server code it knows can say it.
String uploadErrorOf(Object? error) =>
    error is UserFacingError ? error.message : CommonTexts.errorCodes[apiErrorCodeOf(error)] ?? ChatTexts.uploadFailed;
