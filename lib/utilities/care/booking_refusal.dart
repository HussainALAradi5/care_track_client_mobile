import '../../constants/error_codes.dart';
import '../../constants/texts/booking_texts.dart';
import '../../models/common/user_facing_error.dart';
import '../http/error_message.dart';

/// The refusal of a chosen time in the patient's words; staff read others for the same codes. Anything else stays.
Object bookingRefusal(Object error) => switch (apiErrorCodeOf(error)) {
  ErrorCodes.slotUnavailable => UserFacingError(BookingTexts.taken),
  ErrorCodes.clinicianOffShift => UserFacingError(BookingTexts.offShift),
  _ => error,
};
