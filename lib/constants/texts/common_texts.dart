/// Shared UI text; widgets import it instead of hardcoding strings.
class CommonTexts {
  const CommonTexts._();

  static const loading = 'Loading…';
  static const retry = 'Try again';
  static const genericError = 'Something went wrong. Please try again.';
  static const offline = 'You are offline. Check your connection.';
  static const sessionExpired = 'Your session expired. Please sign in again.';
  static const forbidden = 'You do not have access to this.';
  static const signIn = 'Sign in';
  static const signOut = 'Sign out';
  static const signInIntro = 'Sign in with your hospital account to see and book your visits.';
  static const signInFailed = 'Sign-in did not complete. Please try again.';
  static String tooManyRequests(int seconds) =>
      'Too many requests. Try again in $seconds ${seconds == 1 ? 'second' : 'seconds'}.';
  static const keep = 'Keep it';
  static const close = 'Close';
  static const toggleTheme = 'Switch light or dark theme';
  static const hospital = 'Hospital';
  static const loadMore = 'Load more';

  static const navHome = 'Overview';
  static const navBook = 'Book';
  static const navRequests = 'Requests';
  static const navVisits = 'Visits';

  static const errorCodes = <String, String>{
    'ACTING_NOT_ALLOWED': 'You cannot do this for this child here.',
    'BIRTH_DATE_KNOWN': 'Your birth date is already known. Ask your hospital to correct it.',
    'BIRTH_DATE_REQUIRED': 'A birth date is needed first.',
    'CHILD_IS_ADULT': 'This person is old enough to manage their own care.',
    'GUARDIANSHIP_EXISTS': 'You already asked for this child at this hospital.',
    'GUARDIANSHIP_LIMIT': 'There are too many waiting requests, or this child already has four guardians.',
    'GUARDIANSHIP_NOT_FOUND': 'This request is not there any more.',
    'GUARDIANSHIP_STATE_INVALID': 'This request was already decided or has ended.',
    'UNDER_AGE': 'A parent or guardian looks after your care here.',
    'VISIT_HIDING_INVALID': 'Only a visit of a child can be hidden from the guardians.',
    'RATE_LIMITED': 'Too many requests. Try again in a moment.',
    'SCHEDULING_NOT_READY': 'This hospital does not take online bookings yet.',
    'BOOKING_INTERVAL_INVALID': 'Choose a future time of at most two hours.',
    'CLINICIAN_NOT_ASSIGNED': 'This doctor is not on your care team any more.',
    'CLINICIAN_HOSPITAL_ROLE_REQUIRED': 'This doctor cannot take bookings here right now.',
    'CANCELLATION_WINDOW_CLOSED': 'The cancellation window for this appointment has closed.',
    'VERSION_CONFLICT': 'This changed meanwhile. The latest version is now shown.',
    'BOOKING_STATE_INVALID': 'This request can no longer be changed.',
    'APPOINTMENT_STATE_INVALID': 'This appointment can no longer be changed.',
    'BOOKING_OVERLAP': 'You already have a waiting request at this time.',
    'SLOT_UNAVAILABLE': 'This time is already taken. Please choose another.',
    'CHECK_IN_WINDOW_CLOSED': 'Check-in opens 30 minutes before the visit and closes when it ends.',
    'NO_SHOW_TOO_EARLY': 'A missed visit can be recorded 30 minutes after it ends.',
    'NOT_SEEN_TOO_EARLY': 'The consultation can still start; try again after the late-start grace.',
    'CLINICIAN_OFF_SHIFT': 'The doctor has no shift covering this time. Add one on the Shifts tab first, or decline.',
    'CARE_ASSIGNMENT_ENDED': "This doctor is no longer on the patient's care team.",
    'CLINICIAN_ROLE_ENDED': 'This doctor no longer takes consultations here.',
    'PATIENT_ACCOUNT_INACTIVE': "The patient's account is not active.",
    'IDEMPOTENCY_CONFLICT': 'This request was already decided by someone else.',
    'IDEMPOTENCY_KEY_INVALID': 'The request could not be sent safely. Please try again.',
    'LEAVE_BALANCE_EXCEEDED': 'Not enough days of this leave left this year.',
    'LEAVE_DATES_INVALID': 'Choose days within one year, at most 90 days, starting no more than 30 days ago.',
    'LEAVE_OVERLAP': 'You already have leave requested or approved on some of these days.',
    'LEAVE_STATE_INVALID': 'This leave request can no longer be changed.',
    'LEAVE_NOT_EMPLOYED': 'Leave is for people employed in this organization.',
    'LEAVE_DECIDER_INVALID': 'Only their manager or HR decides this request.',
    'SICK_NOTE_IN_USE': 'This sick note is already on another leave request.',
    'SICK_NOTE_NOT_FOUND': 'This sick note was not found among your documents.',
    'ATTENDANCE_ALREADY_IN': 'You already clocked in today.',
    'ATTENDANCE_NOT_IN': 'Clock in first.',
    'ATTENDANCE_ON_LEAVE': 'You are on approved leave today.',
    'ATTENDANCE_USE_SHIFT': 'You have a shift today; clock in to the shift.',
    'CLOCK_IN_WINDOW_CLOSED': 'Clock-in opens 30 minutes before the shift and closes when it ends.',
    'ATTENDANCE_ALREADY_RECORDED': 'You have already clocked in to this shift.',
    'ATTENDANCE_NOT_FOUND': 'Clock in to this shift first.',
    'ATTENDANCE_STATE_INVALID': 'You have already clocked out of this shift.',
    'ROOM_CHECK_OUT_REQUIRED': 'Check out of your room first, then clock out.',
    'SHIFT_NOT_FOUND': 'This shift is no longer on the schedule.',
    'HOSPITAL_INACTIVE': 'This hospital is not active right now.',
    'STAFF_REQUEST_STATE_INVALID': 'This staff request can no longer be changed.',
    'STAFF_REQUEST_SELF_DECISION': 'HR decides this request, never the person who raised it.',
    'STAFF_REQUEST_NOTE_REQUIRED': 'Say why the request is rejected.',
    'STAFF_REQUEST_DUPLICATE': 'You already have a waiting request of this type.',
    'STAFF_REQUEST_NOT_EMPLOYED': 'Staff requests are for people employed in this organization.',
    'MEDIA_NOT_FOUND': 'This file is not available.',
    'MEDIA_SIZE_INVALID': 'This file is empty or larger than 10 MB.',
    'MEDIA_TYPE_INVALID': 'Only PNG, JPEG and PDF files can be added.',
    'MEDIA_UNAVAILABLE': 'This file has not been checked yet.',
    'MEDIA_UNSAFE': 'This file may be harmful and was not saved.',
    'CHAT_ATTACHMENT_INVALID': 'This attachment cannot be used here.',
    'CHAT_NO_ACTIVE_RECIPIENT': 'Nobody in this conversation can receive messages now.',
    'CHAT_NOT_AT_HOSPITAL': 'You are not part of this hospital.',
    'STAFF_CLOCK_IN_REQUIRED': 'Clock in to your shift first.',
    'COVERAGE_WINDOW_CLOSED': 'This room is not yours at this time.',
    'ROOM_OCCUPIED_BY_STAFF': 'Another clinician is still in this room.',
    'COVERAGE_STATE_INVALID': 'This room has already been checked in or out.',
    'ROOM_INACTIVE': 'This room is not in use.',
    'ROOM_COVERAGE_REQUIRED': 'Check in to your room first.',
    'ROOM_OCCUPIED_BY_PATIENT': 'Finish the visit already open in this room first.',
    'SESSION_START_WINDOW_CLOSED': "This visit can't be started now.",
    'SESSION_ALREADY_EXISTS': 'This visit has already started.',
    'SESSION_STATE_INVALID': 'This visit is already finished.',
    'SESSION_HANDOVER_REQUIRED': 'Finish the visit or hand it over before leaving the room.',
    'SUCCESSOR_ROOM_COVERAGE_REQUIRED': 'The other doctor has to check in to this room first.',
    'SUCCESSOR_NOT_FREE':
        'This doctor is not free now: in another room or visit, not at work, or not on the care team.',
    'TAKEOVER_ALREADY_WAITING': 'Another doctor was already asked. Withdraw that request first.',
    'TAKEOVER_NOT_FOUND': 'This request is no longer waiting.',
    'TAKEOVER_NOT_NEEDED':
        'The planned time in this room is over. The next doctor can check in to the room and get the visit.',
    'TAKEOVER_STATE_INVALID': 'This request is no longer waiting.',
    'TREATMENT_TYPE_INACTIVE': 'This treatment is no longer offered.',
    'SESSION_NOT_COMPLETED': 'Finish the visit before prescribing.',
    'PRESCRIPTION_DUPLICATE_MEDICINE': 'This medicine is already on the prescription.',
    'MEDICINE_NOT_AUTHORIZED_AT_HOSPITAL': "This medicine can't be prescribed at this hospital.",
    'PRESCRIPTION_STATE_INVALID': "This prescription can't be changed any more.",
    'LICENCE_REQUIRED': 'Semi-controlled medicines need a valid licence that allows them. Ask HR.',
    'MEDICINE_CONTROLLED': "Only possible on the Ministry of Health's own form.",
    'PICKUP_ALREADY_ATTENDED': 'This patient is being served at a pharmacy now.',
    'PRESCRIPTION_ALLERGY': 'Not saved: a medicine matches an allergy. Write why it is still needed, or change it.',
    'ALLERGY_EXISTS': 'This allergy is already recorded.',
    'ALLERGY_ACTIVE': 'This patient has an active allergy. The latest list is now shown.',
    'ALLERGY_CLOSED': 'This allergy was already closed.',
    'ALLERGY_LIMIT_REACHED': 'This patient already has 100 allergies recorded.',
    'ALLERGY_NOT_FOUND': 'This allergy was not found.',
    'ALLERGY_INVALID': 'Choose one ingredient or group, or write a name.',
    'INGREDIENT_NOT_FOUND': "This is no longer on the hospital's list. Choose another.",
    'TEST_ORDER_DUPLICATE': 'This test is already ordered for this visit and is not done yet.',
    'TEST_ORDER_NOT_FOUND': 'This test was not found.',
    'TEST_ORDER_STATE_INVALID': 'This test changed meanwhile. The latest is now shown.',
    'TEST_RESULT_REVIEWED': 'Another doctor already reviewed this result.',
    'TEST_TYPE_INACTIVE': 'A chosen test is no longer offered. Remove it, or choose another.',
    'TEST_TYPE_NOT_FOUND': 'This test is no longer on the list.',
    'SHIFT_OVERLAP': 'This person already has a shift that overlaps this time.',
    'SHIFT_INTERVAL_INVALID': 'A shift must start in the future and last at most 24 hours.',
    'SHIFT_STARTED': 'This shift has already started, so it stays on record.',
    'SHIFT_IN_USE': 'Visits or room cover are booked in this shift. Move or cancel them first.',
    'CLINICIAN_NOT_FOUND': 'This person is not an active doctor or nurse.',
    'SIGN_IN_AGAIN': 'Sign in again to save your data.',
    'PRIVACY_REQUEST_ALREADY_WAITING':
        'You already have a request of this kind. You can send another after the answer.',
    'PRIVACY_REQUEST_STATE_INVALID': 'This request was already answered or withdrawn.',
    'SIGN_UP_REQUIRED': 'This sign-in has no CareTrack account yet. Finish signing up to use the app.',
    'SIGN_UP_ALREADY_DONE': 'This sign-in already has a CareTrack account.',
    'INVITATION_EMAIL_UNVERIFIED': 'Verify your email from your inbox, then sign in again.',
    'RESIDENCE_CITY_INVALID': 'Choose a city in the country you live in.',
    'HOSPITAL_NOT_FOUND': 'This hospital is no longer available. Please choose another.',
  };
}
