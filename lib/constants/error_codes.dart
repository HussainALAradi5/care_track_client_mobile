/// Server error codes the app acts on (not just shows).
class ErrorCodes {
  const ErrorCodes._();

  static const actingNotAllowed = 'ACTING_NOT_ALLOWED';
  static const medicineControlled = 'MEDICINE_CONTROLLED';
  static const birthDateRequired = 'BIRTH_DATE_REQUIRED';
  static const hospitalClosedThen = 'HOSPITAL_CLOSED_THEN';
  static const slotUnavailable = 'SLOT_UNAVAILABLE';
  static const clinicianOffShift = 'CLINICIAN_OFF_SHIFT';
  static const patientTimeTaken = 'PATIENT_TIME_TAKEN';
  static const bookingOverlap = 'BOOKING_OVERLAP';

  /// The chosen time can't be booked any more; the free times have changed.
  static const timeRefused = {hospitalClosedThen, slotUnavailable, clinicianOffShift, patientTimeTaken, bookingOverlap};
  static const priceChanged = 'PRICE_CHANGED';
  static const priceNotConfigured = 'PRICE_NOT_CONFIGURED';
  static const underAge = 'UNDER_AGE';
  static const signInAgain = 'SIGN_IN_AGAIN';
  static const signUpRequired = 'SIGN_UP_REQUIRED';
  static const invitationNotFound = 'INVITATION_NOT_FOUND';
  static const residenceRequired = 'RESIDENCE_REQUIRED';
  static const mediaSizeInvalid = 'MEDIA_SIZE_INVALID';
  static const mediaTypeInvalid = 'MEDIA_TYPE_INVALID';
  static const mediaUnavailable = 'MEDIA_UNAVAILABLE';
  static const idempotencyConflict = 'IDEMPOTENCY_CONFLICT';
  static const sessionNotFound = 'SESSION_NOT_FOUND';
  static const appointmentStateInvalid = 'APPOINTMENT_STATE_INVALID';
  static const staffClockInRequired = 'STAFF_CLOCK_IN_REQUIRED';
  static const versionConflict = 'VERSION_CONFLICT';
  static const sessionStateInvalid = 'SESSION_STATE_INVALID';
  static const takeoverNotFound = 'TAKEOVER_NOT_FOUND';
  static const prescriptionAllergy = 'PRESCRIPTION_ALLERGY';
  static const attendanceNotAssigned = 'ATTENDANCE_NOT_ASSIGNED';
  static const moveAlreadyRequested = 'MOVE_ALREADY_REQUESTED';
  static const cancellationWindowClosed = 'CANCELLATION_WINDOW_CLOSED';
}
