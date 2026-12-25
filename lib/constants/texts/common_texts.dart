import '../../l10n/texts.dart';

/// Shared UI text; widgets import it instead of hardcoding strings.
class CommonTexts {
  const CommonTexts._();

  static String get loading => texts.commonLoading;
  static String get retry => texts.commonRetry;
  static String get genericError => texts.commonGenericError;
  static String get offline => texts.commonOffline;
  static String get sessionExpired => texts.commonSessionExpired;
  static String get forbidden => texts.commonForbidden;
  static String get signIn => texts.commonSignIn;
  static String get signOut => texts.commonSignOut;
  static String get signInIntro => texts.commonSignInIntro;
  static String get signInFailed => texts.commonSignInFailed;
  static String tooManyRequests(int seconds) => texts.commonSeconds(seconds);
  static String years(int years) => texts.commonYears(years);
  static String months(int months) => texts.commonMonths(months);
  static String shortMinutes(int minutes) => texts.commonShortMinutes(minutes);
  static String shortHours(int hours, int minutes) => texts.commonShortHours(hours, minutes);
  static String shortDays(int days, int hours) => texts.commonShortDays(days, hours);
  static String get language => texts.commonLanguage;
  static String get languageHint => texts.commonLanguageHint;
  static String get languageNotSaved => texts.commonLanguageNotSaved;
  static String get keep => texts.commonKeep;
  static String get close => texts.commonClose;
  static String get toggleTheme => texts.commonToggleTheme;
  static String get hospital => texts.commonHospital;
  static String get loadMore => texts.commonLoadMore;

  static String get navHome => texts.commonNavHome;
  static String get navBook => texts.commonNavBook;
  static String get navRequests => texts.commonNavRequests;
  static String get navVisits => texts.commonNavVisits;

  static Map<String, String> get errorCodes => {
    'ACTING_NOT_ALLOWED': texts.commonErrorCodesActingNotAllowed,
    'BIRTH_DATE_KNOWN': texts.commonErrorCodesBirthDateKnown,
    'BIRTH_DATE_REQUIRED': texts.commonErrorCodesBirthDateRequired,
    'CHILD_IS_ADULT': texts.commonErrorCodesChildIsAdult,
    'GUARDIANSHIP_EXISTS': texts.commonErrorCodesGuardianshipExists,
    'GUARDIANSHIP_LIMIT': texts.commonErrorCodesGuardianshipLimit,
    'GUARDIANSHIP_NOT_FOUND': texts.commonErrorCodesGuardianshipNotFound,
    'GUARDIANSHIP_STATE_INVALID': texts.commonErrorCodesGuardianshipStateInvalid,
    'UNDER_AGE': texts.commonErrorCodesUnderAge,
    'VISIT_HIDING_INVALID': texts.commonErrorCodesVisitHidingInvalid,
    'RATE_LIMITED': texts.commonErrorCodesRateLimited,
    'HOSPITAL_CLOSED_THEN': texts.commonErrorCodesHospitalClosedThen,
    'PRICE_CHANGED': texts.commonErrorCodesPriceChanged,
    'PRICE_NOT_CONFIGURED': texts.commonErrorCodesPriceNotConfigured,
    'CLOSURE_IMPACT_CHANGED': texts.commonErrorCodesClosureImpactChanged,
    'BOOKING_INTERVAL_INVALID': texts.commonErrorCodesBookingIntervalInvalid,
    'CLINICIAN_HOSPITAL_ROLE_REQUIRED': texts.commonErrorCodesClinicianHospitalRoleRequired,
    'CANCELLATION_WINDOW_CLOSED': texts.commonErrorCodesCancellationWindowClosed,
    'VERSION_CONFLICT': texts.commonErrorCodesVersionConflict,
    'BOOKING_STATE_INVALID': texts.commonErrorCodesBookingStateInvalid,
    'APPOINTMENT_STATE_INVALID': texts.commonErrorCodesAppointmentStateInvalid,
    'BOOKING_OVERLAP': texts.commonErrorCodesBookingOverlap,
    'MOVE_ALREADY_REQUESTED': texts.commonErrorCodesMoveAlreadyRequested,
    'SAME_TIME': texts.commonErrorCodesSameTime,
    'SLOT_UNAVAILABLE': texts.commonErrorCodesSlotUnavailable,
    'CHECK_IN_WINDOW_CLOSED': texts.commonErrorCodesCheckInWindowClosed,
    'NO_SHOW_TOO_EARLY': texts.commonErrorCodesNoShowTooEarly,
    'NOT_SEEN_TOO_EARLY': texts.commonErrorCodesNotSeenTooEarly,
    'CLINICIAN_OFF_SHIFT': texts.commonErrorCodesClinicianOffShift,
    'CLINICIAN_ROLE_ENDED': texts.commonErrorCodesClinicianRoleEnded,
    'PATIENT_ACCOUNT_INACTIVE': texts.commonErrorCodesPatientAccountInactive,
    'IDEMPOTENCY_CONFLICT': texts.commonErrorCodesIdempotencyConflict,
    'IDEMPOTENCY_KEY_INVALID': texts.commonErrorCodesIdempotencyKeyInvalid,
    'LEAVE_BALANCE_EXCEEDED': texts.commonErrorCodesLeaveBalanceExceeded,
    'LEAVE_DATES_INVALID': texts.commonErrorCodesLeaveDatesInvalid,
    'LEAVE_OVERLAP': texts.commonErrorCodesLeaveOverlap,
    'LEAVE_STATE_INVALID': texts.commonErrorCodesLeaveStateInvalid,
    'LEAVE_NOT_EMPLOYED': texts.commonErrorCodesLeaveNotEmployed,
    'LEAVE_DECIDER_INVALID': texts.commonErrorCodesLeaveDeciderInvalid,
    'SICK_NOTE_IN_USE': texts.commonErrorCodesSickNoteInUse,
    'SICK_NOTE_NOT_FOUND': texts.commonErrorCodesSickNoteNotFound,
    'ATTENDANCE_ALREADY_IN': texts.commonErrorCodesAttendanceAlreadyIn,
    'ATTENDANCE_NOT_IN': texts.commonErrorCodesAttendanceNotIn,
    'ATTENDANCE_ON_LEAVE': texts.commonErrorCodesAttendanceOnLeave,
    'ATTENDANCE_USE_SHIFT': texts.commonErrorCodesAttendanceUseShift,
    'CLOCK_IN_WINDOW_CLOSED': texts.commonErrorCodesClockInWindowClosed,
    'ATTENDANCE_ALREADY_RECORDED': texts.commonErrorCodesAttendanceAlreadyRecorded,
    'ATTENDANCE_NOT_FOUND': texts.commonErrorCodesAttendanceNotFound,
    'ATTENDANCE_STATE_INVALID': texts.commonErrorCodesAttendanceStateInvalid,
    'ROOM_CHECK_OUT_REQUIRED': texts.commonErrorCodesRoomCheckOutRequired,
    'SHIFT_NOT_FOUND': texts.commonErrorCodesShiftNotFound,
    'HOSPITAL_INACTIVE': texts.commonErrorCodesHospitalInactive,
    'STAFF_REQUEST_STATE_INVALID': texts.commonErrorCodesStaffRequestStateInvalid,
    'STAFF_REQUEST_SELF_DECISION': texts.commonErrorCodesStaffRequestSelfDecision,
    'STAFF_REQUEST_NOTE_REQUIRED': texts.commonErrorCodesStaffRequestNoteRequired,
    'STAFF_REQUEST_DUPLICATE': texts.commonErrorCodesStaffRequestDuplicate,
    'STAFF_REQUEST_NOT_EMPLOYED': texts.commonErrorCodesStaffRequestNotEmployed,
    'MEDIA_NOT_FOUND': texts.commonErrorCodesMediaNotFound,
    'MEDIA_SIZE_INVALID': texts.commonErrorCodesMediaSizeInvalid,
    'MEDIA_TYPE_INVALID': texts.commonErrorCodesMediaTypeInvalid,
    'MEDIA_UNAVAILABLE': texts.commonErrorCodesMediaUnavailable,
    'MEDIA_UNSAFE': texts.commonErrorCodesMediaUnsafe,
    'CHAT_ATTACHMENT_INVALID': texts.commonErrorCodesChatAttachmentInvalid,
    'CHAT_NO_ACTIVE_RECIPIENT': texts.commonErrorCodesChatNoActiveRecipient,
    'CHAT_NOT_AT_HOSPITAL': texts.commonErrorCodesChatNotAtHospital,
    'STAFF_CLOCK_IN_REQUIRED': texts.commonErrorCodesStaffClockInRequired,
    'COVERAGE_WINDOW_CLOSED': texts.commonErrorCodesCoverageWindowClosed,
    'ROOM_OCCUPIED_BY_STAFF': texts.commonErrorCodesRoomOccupiedByStaff,
    'COVERAGE_STATE_INVALID': texts.commonErrorCodesCoverageStateInvalid,
    'ROOM_INACTIVE': texts.commonErrorCodesRoomInactive,
    'ROOM_COVERAGE_REQUIRED': texts.commonErrorCodesRoomCoverageRequired,
    'ROOM_OCCUPIED_BY_PATIENT': texts.commonErrorCodesRoomOccupiedByPatient,
    'SESSION_START_WINDOW_CLOSED': texts.commonErrorCodesSessionStartWindowClosed,
    'SESSION_ALREADY_EXISTS': texts.commonErrorCodesSessionAlreadyExists,
    'SESSION_STATE_INVALID': texts.commonErrorCodesSessionStateInvalid,
    'SESSION_HANDOVER_REQUIRED': texts.commonErrorCodesSessionHandoverRequired,
    'SUCCESSOR_ROOM_COVERAGE_REQUIRED': texts.commonErrorCodesSuccessorRoomCoverageRequired,
    'SUCCESSOR_NOT_FREE': texts.commonErrorCodesSuccessorNotFree,
    'TAKEOVER_ALREADY_WAITING': texts.commonErrorCodesTakeoverAlreadyWaiting,
    'TAKEOVER_NOT_FOUND': texts.commonErrorCodesTakeoverNotFound,
    'TAKEOVER_NOT_NEEDED': texts.commonErrorCodesTakeoverNotNeeded,
    'TAKEOVER_STATE_INVALID': texts.commonErrorCodesTakeoverStateInvalid,
    'TREATMENT_TYPE_INACTIVE': texts.commonErrorCodesTreatmentTypeInactive,
    'SESSION_NOT_COMPLETED': texts.commonErrorCodesSessionNotCompleted,
    'PRESCRIPTION_DUPLICATE_MEDICINE': texts.commonErrorCodesPrescriptionDuplicateMedicine,
    'MEDICINE_NOT_AUTHORIZED_AT_HOSPITAL': texts.commonErrorCodesMedicineNotAuthorizedAtHospital,
    'PRESCRIPTION_STATE_INVALID': texts.commonErrorCodesPrescriptionStateInvalid,
    'LICENCE_REQUIRED': texts.commonErrorCodesLicenceRequired,
    'MEDICINE_CONTROLLED': texts.commonErrorCodesMedicineControlled,
    'PICKUP_ALREADY_ATTENDED': texts.commonErrorCodesPickupAlreadyAttended,
    'PRESCRIPTION_ALLERGY': texts.commonErrorCodesPrescriptionAllergy,
    'ALLERGY_EXISTS': texts.commonErrorCodesAllergyExists,
    'ALLERGY_ACTIVE': texts.commonErrorCodesAllergyActive,
    'ALLERGY_CLOSED': texts.commonErrorCodesAllergyClosed,
    'ALLERGY_LIMIT_REACHED': texts.commonErrorCodesAllergyLimitReached,
    'ALLERGY_NOT_FOUND': texts.commonErrorCodesAllergyNotFound,
    'ALLERGY_INVALID': texts.commonErrorCodesAllergyInvalid,
    'INGREDIENT_NOT_FOUND': texts.commonErrorCodesIngredientNotFound,
    'TEST_ORDER_DUPLICATE': texts.commonErrorCodesTestOrderDuplicate,
    'TEST_ORDER_NOT_FOUND': texts.commonErrorCodesTestOrderNotFound,
    'TEST_ORDER_STATE_INVALID': texts.commonErrorCodesTestOrderStateInvalid,
    'TEST_RESULT_REVIEWED': texts.commonErrorCodesTestResultReviewed,
    'TEST_TYPE_INACTIVE': texts.commonErrorCodesTestTypeInactive,
    'TEST_TYPE_NOT_FOUND': texts.commonErrorCodesTestTypeNotFound,
    'SHIFT_OVERLAP': texts.commonErrorCodesShiftOverlap,
    'SHIFT_INTERVAL_INVALID': texts.commonErrorCodesShiftIntervalInvalid,
    'SHIFT_STARTED': texts.commonErrorCodesShiftStarted,
    'SHIFT_IN_USE': texts.commonErrorCodesShiftInUse,
    'CLINICIAN_NOT_FOUND': texts.commonErrorCodesClinicianNotFound,
    'SIGN_IN_AGAIN': texts.commonErrorCodesSignInAgain,
    'PRIVACY_REQUEST_ALREADY_WAITING': texts.commonErrorCodesPrivacyRequestAlreadyWaiting,
    'PRIVACY_REQUEST_STATE_INVALID': texts.commonErrorCodesPrivacyRequestStateInvalid,
    'SIGN_UP_REQUIRED': texts.commonErrorCodesSignUpRequired,
    'SIGN_UP_ALREADY_DONE': texts.commonErrorCodesSignUpAlreadyDone,
    'INVITATION_EMAIL_UNVERIFIED': texts.commonErrorCodesInvitationEmailUnverified,
    'RESIDENCE_CITY_INVALID': texts.commonErrorCodesResidenceCityInvalid,
    'HOSPITAL_NOT_FOUND': texts.commonErrorCodesHospitalNotFound,
  };
}
