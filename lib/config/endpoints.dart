/// Server routes relative to `{apiUrl}/api`; keep in step with the Spring controllers.
class Endpoints {
  const Endpoints._();

  static const me = '/auth/me';
  static const myPickerStyle = '/auth/me/picker-style';
  static const myLanguage = '/auth/me/language';
  static const myPayslips = '/auth/me/payslips';
  static String myPayslip(String payslipId) => '/auth/me/payslips/$payslipId';
  static const myTeam = '/auth/me/team';
  static const myDepartments = '/auth/me/departments';
  static const signUp = '/auth/sign-up';
  static const linkInvitation = '/auth/link-invitation';
  static const linkCode = '/auth/link-code';
  static const myName = '/auth/me/name';

  // Public catalog (no sign-in needed)
  static const publicCountries = '/public/countries';
  static String publicCities(String countryId) => '/public/countries/$countryId/cities';
  static const publicAllCountries = '/public/places/countries';
  static String publicAllCities(String countryId) => '/public/places/countries/$countryId/cities';
  static const publicHospitals = '/public/hospitals';
  static const hospitalsNearMe = '/hospitals/matching-my-residence';

  static const chatConversations = '/chat/conversations';
  static String chatConversation(String id) => '/chat/conversations/$id';
  static String chatMessages(String id) => '/chat/conversations/$id/messages';
  static String chatRead(String id) => '/chat/conversations/$id/read';
  static String chatDelivered(String id) => '/chat/conversations/$id/delivered';
  static String chatMessage(String id, String messageId) => '${chatMessages(id)}/$messageId';
  static String chatMessageHistory(String id, String messageId) => '${chatMessage(id, messageId)}/history';
  static String chatReaction(String id, String messageId) => '${chatMessage(id, messageId)}/reaction';
  static String chatMute(String id) => '/chat/conversations/$id/mute';
  static String chatHide(String id) => '/chat/conversations/$id/hide';
  static String chatTyping(String id) => '/chat/conversations/$id/typing';
  static String chatAttachments(String id) => '/chat/conversations/$id/attachments';
  static String chatAttachmentDownload(String id, String assetId) => '${chatAttachments(id)}/$assetId/download';
  static const chatHospitals = '/chat/hospitals';
  static String chatContacts(String hospitalId) => '/chat/hospitals/$hospitalId/contacts';
  static const notifications = '/notifications';
  static const notificationsUnreadCount = '/notifications/unread-count';
  static const notificationsReadAll = '/notifications/read-all';
  static const visitReminders = '/patients/me/visit-reminders';
  static const notificationPreferences = '/notifications/preferences';
  static String notificationRead(String id) => '/notifications/$id/read';
  static const privacyNotices = '/privacy/notices';
  static const privacyNoticesDue = '/privacy/notices/due';
  static String privacyNoticeRead(String organizationId) => '/privacy/notices/$organizationId/read';
  static String privacyCopy(String hospitalId) => '/privacy/hospitals/$hospitalId/copy';
  static const privacyRequests = '/privacy/requests';
  static const myPrivacyRequests = '/privacy/requests/mine';
  static String withdrawPrivacyRequest(String id) => '/privacy/requests/$id/withdraw';
  static const myStaffHospitals = '/auth/me/hospitals';
  static const myOrganizations = '/auth/me/organizations';
  // Children and guardians
  static const myChildren = '/guardians/me/children';
  static String stopGuardianship(String guardianshipId) => '$myChildren/$guardianshipId/end';
  static const myNextOfKin = '/patients/me/next-of-kin';
  static const myBirthDate = '/patients/me/birth-date';
  static String patientContacts(String hospitalId, String patientId) =>
      '/hospitals/$hospitalId/patients/$patientId/contacts';
  static String visitHiding(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/hide-from-guardians';

  static const myHospitals = '/patients/me/hospitals';
  static const enrollMe = '/patients/me/hospitals';
  static String freeTimes(String hospitalId, String doctorId) =>
      '/hospitals/$hospitalId/bookable-doctors/$doctorId/free-times';
  static String bookingOptions(String hospitalId) => '/hospitals/$hospitalId/booking-options';
  static String bookableDoctors(String hospitalId) => '/hospitals/$hospitalId/bookable-doctors';
  static String myAppointments(String hospitalId) => '/hospitals/$hospitalId/patients/me/appointments';
  static String createBooking(String hospitalId) => '/hospitals/$hospitalId/bookings';
  static String myBookings(String hospitalId) => '/hospitals/$hospitalId/bookings/mine';
  static String cancelBooking(String hospitalId, String bookingId) =>
      '/hospitals/$hospitalId/bookings/$bookingId/cancel';
  static String moveAppointment(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/move';
  static String cancelAppointment(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/cancel';

  // Staff
  static String hospitalBookings(String hospitalId) => '/hospitals/$hospitalId/bookings';
  static String confirmBooking(String hospitalId, String bookingId) =>
      '/hospitals/$hospitalId/bookings/$bookingId/confirm';
  static String rejectBooking(String hospitalId, String bookingId) =>
      '/hospitals/$hospitalId/bookings/$bookingId/reject';
  static String hospitalAppointments(String hospitalId) => '/hospitals/$hospitalId/appointments';
  static String checkIn(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/check-in';
  static String noShow(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/no-show';
  static String notSeen(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/not-seen';
  static String shifts(String hospitalId) => '/hospitals/$hospitalId/clinician-shifts';
  static String shift(String hospitalId, String shiftId) => '/hospitals/$hospitalId/clinician-shifts/$shiftId';
  static String clinicians(String hospitalId) => '/hospitals/$hospitalId/clinicians';
  static String clinicianAppointments(String hospitalId) => '/hospitals/$hospitalId/clinicians/me/appointments';

  // The visit
  static String appointment(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId';
  static String appointmentSession(String hospitalId, String appointmentId) =>
      '${appointment(hospitalId, appointmentId)}/session';
  static String _session(String hospitalId, String sessionId) => '/hospitals/$hospitalId/sessions/$sessionId';
  static String completeSession(String hospitalId, String sessionId) => '${_session(hospitalId, sessionId)}/complete';
  static String handoverSession(String hospitalId, String sessionId) => '${_session(hospitalId, sessionId)}/handover';
  static String handoverCandidates(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/handover-candidates';
  static String takeoverCandidates(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/takeover-candidates';
  static String takeoverRequest(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/takeover-request';
  static String askTakeover(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/takeover-requests';
  static String _takeover(String hospitalId, String requestId) => '/hospitals/$hospitalId/takeover-requests/$requestId';
  static String acceptTakeover(String hospitalId, String requestId) => '${_takeover(hospitalId, requestId)}/accept';
  static String declineTakeover(String hospitalId, String requestId) => '${_takeover(hospitalId, requestId)}/decline';
  static String withdrawTakeover(String hospitalId, String requestId) => '${_takeover(hospitalId, requestId)}/withdraw';
  static String sessionTreatments(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/treatments';
  static String treatmentTypes(String hospitalId) => '/hospitals/$hospitalId/treatment-types';
  static String medicalHistory(String hospitalId, String patientId) =>
      '/hospitals/$hospitalId/patients/$patientId/medical-history';
  static String familyHistory(String hospitalId, String patientId) =>
      '/hospitals/$hospitalId/patients/$patientId/family-history';
  static String allergies(String hospitalId, String patientId) =>
      '/hospitals/$hospitalId/patients/$patientId/allergies';
  static String noKnownAllergies(String hospitalId, String patientId) =>
      '${allergies(hospitalId, patientId)}/none-known';
  static String closeAllergy(String hospitalId, String patientId, String allergyId) =>
      '${allergies(hospitalId, patientId)}/$allergyId/close';
  static String sessionPrescriptions(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/prescriptions';
  static String allergyCheck(String hospitalId, String sessionId) =>
      '${sessionPrescriptions(hospitalId, sessionId)}/allergy-check';
  static String myRoomsToday(String hospitalId) => '/hospitals/$hospitalId/clinicians/me/room-coverages/today';
  static String roomCheckIn(String hospitalId, String coverageId) =>
      '/hospitals/$hospitalId/room-coverages/$coverageId/check-in';
  static String roomCheckOut(String hospitalId, String coverageId) =>
      '/hospitals/$hospitalId/room-coverages/$coverageId/check-out';

  // Staff requests (one Organization's)
  static String staffRequests(String organizationId) => '/organizations/$organizationId/staff-requests';
  static String myStaffRequests(String organizationId) => '${staffRequests(organizationId)}/mine';
  static String decideStaffRequest(String organizationId, String requestId) =>
      '${staffRequests(organizationId)}/$requestId/decision';
  static String cancelStaffRequest(String organizationId, String requestId) =>
      '${staffRequests(organizationId)}/$requestId/cancel';

  // Attendance
  static String attendanceToday(String hospitalId) => '/hospitals/$hospitalId/attendance/me/today';
  static String clockIn(String hospitalId) => '/hospitals/$hospitalId/attendance/me/clock-in';
  static String clockOut(String hospitalId) => '/hospitals/$hospitalId/attendance/me/clock-out';
  static String shiftClockIn(String hospitalId, String shiftId) => '${shift(hospitalId, shiftId)}/clock-in';
  static String shiftClockOut(String hospitalId, String shiftId) => '${shift(hospitalId, shiftId)}/clock-out';
  static String myAttendance(String hospitalId) => '/hospitals/$hospitalId/attendance/me';
  static String attendanceDay(String hospitalId) => '/hospitals/$hospitalId/attendance/day';

  static String licence(String organizationId, String userId) =>
      '/organizations/$organizationId/employees/$userId/licence';

  // Leave (one Organization's)
  static String myLeave(String organizationId) => '/organizations/$organizationId/leave/mine';
  static String leaveRequests(String organizationId) => '/organizations/$organizationId/leave/requests';
  static String leaveDecision(String organizationId, String requestId) =>
      '${leaveRequests(organizationId)}/$requestId/decision';
  static String leaveCancel(String organizationId, String requestId) =>
      '${leaveRequests(organizationId)}/$requestId/cancel';

  // Documents
  static const myDocuments = '/patients/me/documents';
  static String myDocument(String documentId) => '/patients/me/documents/$documentId';
  static String visitDocuments(String hospitalId, String appointmentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/documents';
  static String visitDocument(String hospitalId, String appointmentId, String documentId) =>
      '/hospitals/$hospitalId/appointments/$appointmentId/documents/$documentId';

  // Pharmacy
  static String cancelPrescription(String hospitalId, String prescriptionId) =>
      '/hospitals/$hospitalId/prescriptions/$prescriptionId/cancel';
  static String medicines(String hospitalId) => '/hospitals/$hospitalId/medicines';
  static String ingredients(String hospitalId) => '/hospitals/$hospitalId/ingredients';
  static String ingredientGroups(String hospitalId) => '/hospitals/$hospitalId/ingredient-groups';
  static const myCharges = '/patients/me/charges';
  static const myReceipts = '/patients/me/receipts';
  static String myReceipt(String receiptId) => '$myReceipts/$receiptId';

  static const myPrescriptions = '/patients/me/prescriptions';
  static String myPrescription(String prescriptionId) => '$myPrescriptions/$prescriptionId';

  // Tests and results
  static String sessionTestOrders(String hospitalId, String sessionId) =>
      '${_session(hospitalId, sessionId)}/test-orders';
  static String _testOrders(String hospitalId) => '/hospitals/$hospitalId/test-orders';
  static String testsToReview(String hospitalId) => '${_testOrders(hospitalId)}/to-review';
  static String testOrder(String hospitalId, String orderId) => '${_testOrders(hospitalId)}/$orderId';
  static String cancelTestOrder(String hospitalId, String orderId) => '${testOrder(hospitalId, orderId)}/cancel';
  static String reviewTestResult(String hospitalId, String orderId) => '${testOrder(hospitalId, orderId)}/review';
  static String testFile(String hospitalId, String orderId, String fileId) =>
      '${testOrder(hospitalId, orderId)}/files/$fileId';
  static String testTypes(String hospitalId) => '/hospitals/$hospitalId/test-types';
  static const myTestOrders = '/patients/me/test-orders';
  static String myTestOrder(String orderId) => '$myTestOrders/$orderId';
  static String myTestFile(String orderId, String fileId) => '${myTestOrder(orderId)}/files/$fileId';

  // Accounting (one Organization's books)
  static String _books(String organizationId) => '/organizations/$organizationId/accounting';
  static String accountingStatus(String organizationId) => '${_books(organizationId)}/status';
  static String monthSummary(String organizationId) => '${_books(organizationId)}/reports/month-summary';
  static String report(String organizationId, String kind) => '${_books(organizationId)}/reports/$kind';
  static String journal(String organizationId) => '${_books(organizationId)}/journal-entries';
  static String journalEntry(String organizationId, String entryId) =>
      '${_books(organizationId)}/journal-entries/$entryId';
}
