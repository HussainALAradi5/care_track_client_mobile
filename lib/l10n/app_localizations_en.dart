// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get identityFirstName => 'First name';

  @override
  String get identityMiddleName => 'Middle name';

  @override
  String get identityFamilyName => 'Family name';

  @override
  String get identityNameHint => 'Enter your names as on your ID card.';

  @override
  String get identityAskQuestion => 'Did a hospital give you a code?';

  @override
  String get identityAskHint =>
      'It is on the paper that Reception printed for you. It opens the record that the hospital already has.';

  @override
  String get identityHaveCode => 'I have a code';

  @override
  String get identityNoCode => 'I have no code';

  @override
  String get identityCode => 'Code';

  @override
  String get identityCodeHint => 'Ten letters and digits';

  @override
  String get identityBirthDate => 'Birth date';

  @override
  String get identityOpen => 'Open my record';

  @override
  String get identityOpened => 'Welcome to CareTrack. Your record is open.';

  @override
  String get identityWantsBoth => 'Enter the code and your birth date.';

  @override
  String get identityNameTitle => 'Your name';

  @override
  String get identityNameSave => 'Save name';

  @override
  String get identityNameSaved => 'Name saved.';

  @override
  String get identityNameLocked => 'Checked with your ID card. Ask Reception to change it.';

  @override
  String get identityBringCard => 'Bring your ID card to your next visit.';

  @override
  String get identityCardChecked => 'ID card checked';

  @override
  String identityCprEnd(String digits) {
    return 'CPR ends in $digits';
  }

  @override
  String get notificationTypeLabelsHospitalJoined => 'Registered at a hospital';

  @override
  String get notificationSentencesHospitalJoined => 'You are now registered at a hospital';

  @override
  String get serverErrorNameChecked => 'Ask the hospital to change this name.';

  @override
  String get serverErrorSignInCodeInvalid =>
      'This code doesn\'t work. Check it and your birth date, or ask Reception for a new one.';

  @override
  String get notificationTypeLabelsVisitReminder => 'Visit reminder';

  @override
  String get notificationSentencesVisitReminder => 'You have a visit coming up';

  @override
  String get reminderChannel => 'Visit reminders';

  @override
  String get reminderQuietChannel => 'Visit reminders in quiet hours';

  @override
  String get reminderAlertTitle => 'Visit reminder';

  @override
  String get moveMove => 'Move';

  @override
  String get moveTitle => 'Move this visit';

  @override
  String get moveSubtitle => 'Choose another time with the same doctor. The hospital then confirms it.';

  @override
  String get moveNow => 'Your visit now';

  @override
  String get moveNewTime => 'New time';

  @override
  String get moveChooseTime => 'Choose a time above';

  @override
  String moveStays(String time) {
    return 'Your visit on $time stays until the hospital confirms the new time.';
  }

  @override
  String get moveSend => 'Ask to move';

  @override
  String get moveSent => 'Request sent. Your visit stays until the hospital confirms the new time.';

  @override
  String get moveNotMovable => 'This visit can\'t be moved';

  @override
  String get moveNotMovableHint => 'It has changed, or the time to cancel or move it has passed.';

  @override
  String get moveKeep => 'Keep the old time';

  @override
  String moveAsked(String time) {
    return 'You asked to move this to $time';
  }

  @override
  String get moveWithdraw => 'Withdraw';

  @override
  String get moveWithdrawTitle => 'Withdraw this request?';

  @override
  String get moveWithdrawBody => 'Your visit stays at the old time.';

  @override
  String get moveCancelBody =>
      'Your request for another time ends too. Tell the hospital why, so they can offer the time to someone else.';

  @override
  String moveMovedTo(String time) {
    return 'Moved to $time';
  }

  @override
  String moveFrom(String time) {
    return 'Instead of $time';
  }

  @override
  String get moveConfirmTitle => 'Move this visit?';

  @override
  String moveConfirmBody(String time) {
    return 'The visit on $time is then free.';
  }

  @override
  String get moveConfirmed => 'Visit moved. The patient is told.';

  @override
  String get moveRejectBody => 'The visit stays as it is. The patient sees your reason.';

  @override
  String get notificationSentencesVisitMoved => 'Your visit was moved';

  @override
  String get notificationTypeLabelsVisitMoved => 'Visit moved';

  @override
  String get notificationSentencesVisitNotMoved => 'Your visit stays at the old time';

  @override
  String get notificationTypeLabelsVisitNotMoved => 'Visit not moved';

  @override
  String get notificationSentencesAppointmentMoved => 'A visit was moved';

  @override
  String get notificationTypeLabelsAppointmentMoved => 'A patient\'s visit moved';

  @override
  String get commonErrorCodesMoveAlreadyRequested => 'You already asked to move this visit.';

  @override
  String get commonErrorCodesSameTime => 'The visit is already at this time. Choose another.';

  @override
  String reminderHospitalTime(String time) {
    return '$time (hospital time)';
  }

  @override
  String reminderTwoDays(String time) {
    return 'You have a visit in two days, at $time. You can still move or cancel it.';
  }

  @override
  String reminderTomorrow(String time) {
    return 'You have a visit tomorrow at $time.';
  }

  @override
  String reminderChildTwoDays(String time) {
    return 'A child you look after has a visit in two days, at $time. You can still move or cancel it.';
  }

  @override
  String reminderChildTomorrow(String time) {
    return 'A child you look after has a visit tomorrow at $time.';
  }

  @override
  String get reminderOfferTitle => 'Shall we remind you of your visits?';

  @override
  String get reminderOfferMessage =>
      'Your phone can remind you two evenings before a visit and the evening before, also when CareTrack is closed. It shows only the time, without names or the hospital. Your phone will ask you to allow it.';

  @override
  String get reminderOfferAccept => 'Remind me';

  @override
  String get reminderOfferDecline => 'Not now';

  @override
  String get reminderStatusOn => 'This phone shows visit reminders';

  @override
  String get reminderStatusOff => 'This phone does not show visit reminders';

  @override
  String get reminderTurnOn => 'Turn on';

  @override
  String get paymentTitle => 'Payments';

  @override
  String get paymentSubtitle => 'What is still to pay, and your receipts.';

  @override
  String get paymentToPay => 'To pay';

  @override
  String get paymentWhere => 'Pay at the desk of the hospital.';

  @override
  String get paymentNothing => 'Nothing to pay';

  @override
  String get paymentReceipts => 'Receipts';

  @override
  String get paymentNoReceipts => 'No receipts yet';

  @override
  String get paymentNoReceiptsHint => 'Receipts appear here after you pay at a hospital.';

  @override
  String get paymentReceipt => 'Receipt';

  @override
  String get paymentPatient => 'Patient';

  @override
  String get paymentDate => 'Date';

  @override
  String get paymentMethod => 'Paid by';

  @override
  String get paymentReference => 'Slip number';

  @override
  String get paymentTakenBy => 'Taken by';

  @override
  String get paymentTotal => 'Total paid';

  @override
  String get paymentGivenBack => 'Given back';

  @override
  String get paymentStillOpen => 'Still to pay today';

  @override
  String get paymentCancelled => 'Cancelled';

  @override
  String get paymentCancelledNote => 'This receipt was entered by mistake and doesn\'t count.';

  @override
  String get paymentRefunded => 'Money given back';

  @override
  String get paymentConsultation => 'Consultation';

  @override
  String get paymentMedicine => 'Medicine';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentCard => 'Card';

  @override
  String get paymentBankTransfer => 'Bank transfer';

  @override
  String paymentOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments are open',
      one: '1 payment is open',
    );
    return '$_temp0';
  }

  @override
  String paymentAmount(String amount) {
    return '$amount BHD';
  }

  @override
  String paymentLeftOf(String left, String all) {
    return '$left of $all BHD';
  }

  @override
  String get notificationTypeLabelsPaymentCancelled => 'Payment cancelled';

  @override
  String get notificationSentencesPaymentCancelled => 'A payment was entered by mistake and cancelled';

  @override
  String get serverErrorPaymentReceiptCancelled => 'This receipt was cancelled.';

  @override
  String get serverErrorPaymentReceiptCancelTooLate =>
      'A receipt can be cancelled only on the day of the payment. Give the money back instead.';

  @override
  String get serverErrorPaymentReceiptHasRefund =>
      'Money of this receipt was already given back, so it can\'t be cancelled.';

  @override
  String get serverErrorPaymentReceiptNotFound => 'Receipt not found.';

  @override
  String get accountingNavBooks => 'Books';

  @override
  String get accountingNavJournal => 'Journal';

  @override
  String get accountingNavReports => 'Reports';

  @override
  String get accountingNoOrganization => 'Your account has no organization-wide role yet.';

  @override
  String get accountingNoOrganizationHint => 'An administrator grants the accountant role for an organization.';

  @override
  String get accountingLockedTitle => 'Not available for your role';

  @override
  String get accountingLockedHint => 'Ask an administrator if you need this screen.';

  @override
  String get accountingBooksTitle => 'Books';

  @override
  String get accountingBooksSubtitle => 'How the month is going, next to the month before.';

  @override
  String get accountingNotSetUp => 'The books are not set up yet';

  @override
  String get accountingNotSetUpHint => 'Set them up on the web: it creates the chart of accounts and opens this year.';

  @override
  String get accountingRevenue => 'Revenue';

  @override
  String get accountingExpenses => 'Expenses';

  @override
  String get accountingNetResult => 'Net result';

  @override
  String get accountingCashAndBank => 'Cash and bank';

  @override
  String get accountingEntriesPosted => 'Entries posted';

  @override
  String get accountingDrafts => 'Drafts waiting';

  @override
  String accountingVersus(Object month) {
    return 'vs $month';
  }

  @override
  String get accountingTopRevenue => 'Largest revenue';

  @override
  String get accountingTopExpenses => 'Largest expenses';

  @override
  String get accountingNothingYet => 'Nothing posted this month yet.';

  @override
  String get accountingJournalTitle => 'Journal';

  @override
  String get accountingJournalSubtitle => 'Posted entries and drafts, newest first. Write and post them on the web.';

  @override
  String get accountingJournalEmpty => 'No journal entries yet.';

  @override
  String get accountingAllHospitals => 'Whole organization';

  @override
  String get accountingDebit => 'Debit';

  @override
  String get accountingCredit => 'Credit';

  @override
  String get accountingDraft => 'Draft';

  @override
  String get accountingPosted => 'Posted';

  @override
  String get accountingReversed => 'Reversed';

  @override
  String get accountingReportsTitle => 'Reports';

  @override
  String get accountingReportsSubtitle => 'Statements from posted entries, up to today (income this year).';

  @override
  String get accountingTrialBalance => 'Trial balance';

  @override
  String get accountingIncomeStatement => 'Income statement';

  @override
  String get accountingBalanceSheet => 'Balance sheet';

  @override
  String get allergyTitle => 'Allergies';

  @override
  String get allergyNoneKnown => 'No known allergies';

  @override
  String get allergyNotAsked => 'Nobody has asked about allergies';

  @override
  String get allergyNotAskedMine => 'Tell your doctor or nurse about any allergy.';

  @override
  String get allergyLoadFailed => 'Allergies could not be loaded';

  @override
  String allergyRecorded(Object active) {
    return 'Allergies: $active';
  }

  @override
  String allergyConfirmedBy(Object name, Object day) {
    return 'Asked by $name on $day';
  }

  @override
  String allergyRecordedBy(Object name, Object day) {
    return 'Recorded by $name on $day';
  }

  @override
  String get allergyAdd => 'Add allergy';

  @override
  String get allergyAdded => 'Allergy recorded.';

  @override
  String get allergyKind => 'What is it?';

  @override
  String get allergyKindsIngredient => 'Medicine ingredient';

  @override
  String get allergyKindsGroup => 'Group of ingredients';

  @override
  String get allergyKindsWritten => 'Not a medicine';

  @override
  String get allergyChooseIngredient => 'Choose an ingredient';

  @override
  String get allergyChooseGroup => 'Choose a group';

  @override
  String get allergyName => 'Name';

  @override
  String get allergyWrittenHint => 'A written name, such as latex, can\'t be compared with medicines.';

  @override
  String get allergyReaction => 'Reaction (optional)';

  @override
  String get allergySeverity => 'Severity';

  @override
  String get allergySeveritiesMild => 'Mild';

  @override
  String get allergySeveritiesModerate => 'Moderate';

  @override
  String get allergySeveritiesSevere => 'Severe';

  @override
  String get allergySeveritiesUnknown => 'Severity unknown';

  @override
  String get allergyClose => 'Close allergy';

  @override
  String get allergyCloseHint =>
      'For an allergy that was wrong or is over. It stops blocking medicines and stays readable.';

  @override
  String get allergyReason => 'Reason';

  @override
  String get allergyClosed => 'Closed';

  @override
  String get allergyClosedDone => 'Allergy closed.';

  @override
  String allergyClosedBy(Object name, Object day) {
    return 'Closed by $name on $day';
  }

  @override
  String allergyCloseReason(Object reason) {
    return 'Reason: $reason';
  }

  @override
  String get allergyConfirmNone => 'Confirm no known allergies';

  @override
  String get allergyConfirmNoneHint =>
      'Only when the patient was asked and knows of none. Your name is saved with the answer.';

  @override
  String get allergyConfirmedNone => 'No known allergies confirmed.';

  @override
  String allergyMatch(Object allergies) {
    return 'Allergy: $allergies';
  }

  @override
  String allergyRelated(Object allergies) {
    return 'Related to an allergy: $allergies';
  }

  @override
  String get allergyNoIngredients => 'Not checked: this medicine has no ingredients yet';

  @override
  String get allergyNotCheckedNotAsked => 'Not checked: nobody has asked this patient about allergies';

  @override
  String get allergyNoMatch => 'Matches no recorded allergy';

  @override
  String allergyNoMatch2(Object written) {
    return 'No match found, but not compared: $written';
  }

  @override
  String get allergyCheckFailed => 'This medicine could not be checked';

  @override
  String get allergyWhyNeeded => 'Why is this medicine still needed?';

  @override
  String get allergyWhyNeededHint => 'The pharmacist sees this too.';

  @override
  String get allergyReasonOutdated => 'You wrote this before another allergy was recorded. Read the allergies again.';

  @override
  String get allergyReasonKeep => 'Reason still applies';

  @override
  String allergyPrescribedAnyway(Object reason) {
    return 'Prescribed despite an allergy: $reason';
  }

  @override
  String get allergyChecking => 'Allergies are being checked. You can prescribe after that.';

  @override
  String get allergyCannotCheck => 'Allergies can\'t be checked now, so nothing can be prescribed.';

  @override
  String get allergyReasonNeeded => 'Write why each medicine that matches an allergy is still needed, or change it.';

  @override
  String get appointmentListTitle => 'Appointments';

  @override
  String get appointmentEmpty => 'No appointments yet.';

  @override
  String get appointmentEmptyHint => 'When the hospital confirms a request, it becomes an appointment.';

  @override
  String get appointmentCancel => 'Cancel';

  @override
  String get appointmentCancelTitle => 'Cancel this appointment?';

  @override
  String get appointmentCancelBody => 'Tell the hospital why, so they can offer the time to someone else.';

  @override
  String get appointmentCancelConfirm => 'Cancel appointment';

  @override
  String get appointmentCancelReason => 'Reason';

  @override
  String get appointmentCancelled => 'Appointment cancelled.';

  @override
  String get appointmentCancelWindow => 'Free cancellation';

  @override
  String get appointmentCancelWindowClosed => 'Cancellation closed';

  @override
  String get appointmentStepRequested => 'Requested';

  @override
  String get appointmentStepConfirmed => 'Confirmed';

  @override
  String get appointmentStepCheckedIn => 'Checked in';

  @override
  String get appointmentStepCompleted => 'Visit completed';

  @override
  String get appointmentStepCancelled => 'Cancelled';

  @override
  String get appointmentStepMissed => 'Missed';

  @override
  String get appointmentStepNotSeen => 'Not seen';

  @override
  String get attendanceNav => 'Attendance';

  @override
  String get attendanceTitle => 'Attendance';

  @override
  String get attendanceSubtitle => 'Clock in when you start and out when you leave, at the hospital you work at.';

  @override
  String get attendanceNotAssigned => 'You do not work at this hospital, so there is nothing to clock in to here.';

  @override
  String get attendanceNoHours => 'Your hospital has not set its working hours yet.';

  @override
  String get attendanceOffDay => 'Today is not a working day here.';

  @override
  String attendanceOnShift(Object time) {
    return 'You have a shift today at $time.';
  }

  @override
  String attendanceOnLeave(Object type) {
    return 'You are on $type today.';
  }

  @override
  String get attendanceClockIn => 'Clock in';

  @override
  String get attendanceClockOut => 'Clock out';

  @override
  String get attendanceClockedIn => 'Clocked in. Have a good day.';

  @override
  String get attendanceClockedOut => 'Clocked out. See you next time.';

  @override
  String attendanceInAt(Object time) {
    return 'In at $time';
  }

  @override
  String attendanceOutAt(Object time) {
    return 'Out at $time';
  }

  @override
  String attendanceLate(Object minutes) {
    return '$minutes late';
  }

  @override
  String attendanceWorked(Object minutes) {
    return '$minutes worked';
  }

  @override
  String get attendanceHistoryTitle => 'Last two weeks';

  @override
  String get attendanceNoHistory => 'No days yet.';

  @override
  String get attendanceTeamTitle => 'My team today';

  @override
  String get attendanceTeamLead => 'The people who report to you at this hospital.';

  @override
  String attendanceExpected(Object time) {
    return 'Expected $time';
  }

  @override
  String attendanceHoursMinutes(Object hours, Object rest) {
    return '$hours h $rest min';
  }

  @override
  String attendanceMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String get attendanceWeekDays1 => 'Sun';

  @override
  String get attendanceWeekDays2 => 'Mon';

  @override
  String get attendanceWeekDays3 => 'Tue';

  @override
  String get attendanceWeekDays4 => 'Wed';

  @override
  String get attendanceWeekDays5 => 'Thu';

  @override
  String get attendanceWeekDays6 => 'Fri';

  @override
  String get attendanceWeekDays7 => 'Sat';

  @override
  String get bookingWizardTitle => 'Book a visit';

  @override
  String get bookingStepHospital => 'Hospital';

  @override
  String get bookingStepClinician => 'Doctor';

  @override
  String get bookingStepTime => 'Time';

  @override
  String get bookingStepReview => 'Review';

  @override
  String get bookingNoHospitals => 'You are not enrolled at a hospital yet.';

  @override
  String get bookingNoHospitalsHint => 'Find a hospital near you and register as a patient, or ask its reception.';

  @override
  String get bookingOtherHospital => 'Find another hospital';

  @override
  String get bookingNoPrice => 'This clinic hasn\'t set its price yet, so it can\'t be booked.';

  @override
  String get bookingSearchDoctor => 'Search for a doctor';

  @override
  String get bookingYourDoctor => 'Your doctor';

  @override
  String get bookingNoDoctors => 'No doctors here yet';

  @override
  String get bookingNoDoctorsHint => 'This hospital has no doctors that can be booked.';

  @override
  String get bookingNoDoctorMatch => 'No doctor matches';

  @override
  String get bookingNoDoctorMatchHint => 'Try another name.';

  @override
  String get bookingClosedDay => 'Closed';

  @override
  String get bookingPrice => 'Price';

  @override
  String bookingClosed(String reason) {
    return 'Closed: $reason';
  }

  @override
  String bookingGoInstead(String hospital) {
    return 'You can go to $hospital instead.';
  }

  @override
  String bookingZoneNote(String zone) {
    return 'Times are on the hospital\'s clock: $zone';
  }

  @override
  String get priceNotSet => 'Price not set yet';

  @override
  String get priceFreeConsultation => 'Free consultation';

  @override
  String get priceFree => 'Free';

  @override
  String priceConsultation(String amount) {
    return 'Consultation $amount BHD';
  }

  @override
  String pricePaidThere(String amount) {
    return '$amount BHD, paid at the hospital';
  }

  @override
  String appointmentCancelledByStaff(String reason) {
    return 'The hospital cancelled this visit: $reason';
  }

  @override
  String appointmentCancelledAsAsked(String reason) {
    return 'Cancelled as you asked: $reason';
  }

  @override
  String appointmentClosedByHospital(String reason) {
    return 'The hospital is closed on that day: $reason';
  }

  @override
  String get appointmentBookAgain => 'Book again';

  @override
  String get bookingDuration => 'Length';

  @override
  String bookingMinutes(Object m) {
    return '$m min';
  }

  @override
  String get bookingReviewNote => 'This is a request. The hospital still has to confirm it.';

  @override
  String get bookingSubmit => 'Send request';

  @override
  String get bookingYourChoice => 'Your choice';

  @override
  String get bookingTaken => 'This time was just taken. Choose another.';

  @override
  String get bookingOffShift => 'The doctor doesn\'t work at this time. Choose another.';

  @override
  String get slotWeekBefore => 'Week before';

  @override
  String get slotWeekAfter => 'Week after';

  @override
  String get slotNext => 'Next free time';

  @override
  String slotFree(Object count) {
    return '$count free';
  }

  @override
  String get slotNoneFree => 'None free';

  @override
  String get slotSelected => 'Selected';

  @override
  String get slotHasOwn => 'You have a visit or a request on this day';

  @override
  String get slotNothingFree => 'No free times on this day.';

  @override
  String get slotNothingMine => 'You have no visits or requests on this day.';

  @override
  String get slotNothingAtAll => 'No times yet. Choose another doctor, or call the hospital.';

  @override
  String slotFilterFree(Object count) {
    return 'Available ($count)';
  }

  @override
  String slotFilterAll(Object count) {
    return 'All ($count)';
  }

  @override
  String slotFilterMine(Object count) {
    return 'My visits ($count)';
  }

  @override
  String get slotMyVisit => 'My visit';

  @override
  String get slotMyRequest => 'My request';

  @override
  String get slotCurrent => 'Old time';

  @override
  String get slotUnavailable => 'Unavailable';

  @override
  String get slotMorning => 'Morning';

  @override
  String get slotAfternoon => 'Afternoon';

  @override
  String get slotEvening => 'Evening';

  @override
  String get bookingSubmitted => 'Request sent. You will see it here once staff decide.';

  @override
  String get bookingListTitle => 'My requests';

  @override
  String get bookingEmptyList => 'No booking requests yet.';

  @override
  String get bookingEmptyListHint => 'Book a visit and it will show up here.';

  @override
  String get bookingBookNow => 'Book a visit';

  @override
  String get bookingWithdraw => 'Withdraw';

  @override
  String get bookingCancelTitle => 'Withdraw this request?';

  @override
  String get bookingCancelBody => 'The hospital will no longer see it.';

  @override
  String get bookingCancelled => 'Request withdrawn.';

  @override
  String get bookingRejectedBecause => 'Reason given';

  @override
  String get bookingBack => 'Back';

  @override
  String get bookingNext => 'Continue';

  @override
  String get careModeLabel => 'Show';

  @override
  String get careModeWork => 'Work';

  @override
  String get careModeCare => 'My care';

  @override
  String get careModeRegister => 'Register as a patient here';

  @override
  String get careModeRegistered => 'Registered here';

  @override
  String careModeDone(Object hospital) {
    return 'You are registered as a patient at $hospital.';
  }

  @override
  String get careModeFindHospitals => 'Find a hospital';

  @override
  String get careModeBackToApp => 'Back to CareTrack';

  @override
  String get careModeHospitals => 'Hospitals near you';

  @override
  String get careModeNoResidence => 'We do not know where you live yet';

  @override
  String get careModeNoResidenceHint =>
      'Use Find a hospital to search every hospital by country and city, and register there.';

  @override
  String get chatTitle => 'Messages';

  @override
  String get chatEmpty => 'No conversations yet';

  @override
  String get chatEmptyHint => 'Start one with someone at your hospital.';

  @override
  String get chatNewConversation => 'New conversation';

  @override
  String get chatChooseHospital => 'Hospital';

  @override
  String get chatSearchPeople => 'Search people';

  @override
  String chatAbout(Object name, Object child) {
    return '$name · about $child';
  }

  @override
  String chatGuardianOf(Object child) {
    return 'Guardian of $child';
  }

  @override
  String get chatPatientSupport => 'Message patient support';

  @override
  String get chatNoContacts => 'Nobody you can reach yet';

  @override
  String get chatTyping => 'is typing';

  @override
  String get chatAttach => 'Attach a file';

  @override
  String get chatCheckingFile => 'Checking the file';

  @override
  String get chatUploadFailed => 'Could not upload this file';

  @override
  String get chatRemoveUpload => 'Remove';

  @override
  String get chatEdit => 'Edit';

  @override
  String get chatDelete => 'Delete';

  @override
  String get chatHistoryTitle => 'Earlier versions';

  @override
  String get chatMute => 'Mute';

  @override
  String get chatUnmute => 'Unmute';

  @override
  String get chatHide => 'Hide conversation';

  @override
  String get chatNoRecipients => 'Nobody in this conversation can receive messages now.';

  @override
  String get chatDuplicateKey => 'This message could not be sent. Please write it again.';

  @override
  String get chatNotAtHospital => 'You are not part of this hospital.';

  @override
  String chatSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'You are sending very fast. Your message goes out in $seconds seconds.',
      one: 'You are sending very fast. Your message goes out in 1 second.',
    );
    return '$_temp0';
  }

  @override
  String get chatKindsStaff => 'Colleague';

  @override
  String get chatKindsPatientCare => 'Care team';

  @override
  String get chatKindsPatientSupport => 'Patient support';

  @override
  String get chatOpen => 'Open messages';

  @override
  String get chatComposerHint => 'Write a message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatReply => 'Reply';

  @override
  String get chatReplyingTo => 'Replying to';

  @override
  String get chatCancel => 'Cancel';

  @override
  String get chatSending => 'Sending...';

  @override
  String get chatNotSent => 'Not sent';

  @override
  String get chatRetry => 'Retry';

  @override
  String get chatDeleted => 'This message was deleted';

  @override
  String get chatEdited => 'edited';

  @override
  String get chatAttachments => 'Attachment';

  @override
  String get chatLoadOlder => 'Show earlier messages';

  @override
  String get chatLoadFailed => 'Could not load this conversation.';

  @override
  String get chatDelivered => 'Delivered';

  @override
  String get chatRead => 'Read';

  @override
  String get chatSent => 'Sent';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonGenericError => 'Something went wrong. Please try again.';

  @override
  String get commonOffline => 'You are offline. Check your connection.';

  @override
  String get commonSessionExpired => 'Your session expired. Please sign in again.';

  @override
  String get commonForbidden => 'You do not have access to this.';

  @override
  String get commonSignIn => 'Sign in';

  @override
  String get commonSignOut => 'Sign out';

  @override
  String get commonSignInIntro => 'Sign in with your hospital account to see and book your visits.';

  @override
  String get commonSignInFailed => 'Sign-in did not complete. Please try again.';

  @override
  String commonSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Too many requests. Try again in $seconds seconds.',
      one: 'Too many requests. Try again in 1 second.',
    );
    return '$_temp0';
  }

  @override
  String commonYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years years', one: '1 year');
    return '$_temp0';
  }

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months months', one: '1 month');
    return '$_temp0';
  }

  @override
  String commonShortMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String commonShortHours(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String commonShortDays(Object days, Object hours) {
    return '$days d $hours h';
  }

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonLanguageHint => 'Used on every device you sign in on.';

  @override
  String get commonLanguageNotSaved => 'The language could not be saved to your account. It is used on this device.';

  @override
  String get commonKeep => 'Keep it';

  @override
  String get commonClose => 'Close';

  @override
  String get commonToggleTheme => 'Switch light or dark theme';

  @override
  String get commonHospital => 'Hospital';

  @override
  String get commonLoadMore => 'Load more';

  @override
  String get commonNavHome => 'Overview';

  @override
  String get commonNavBook => 'Book';

  @override
  String get commonNavRequests => 'Requests';

  @override
  String get commonNavVisits => 'Visits';

  @override
  String get commonErrorCodesActingNotAllowed => 'You cannot do this for this child here.';

  @override
  String get commonErrorCodesBirthDateKnown => 'Your birth date is already known. Ask your hospital to correct it.';

  @override
  String get commonErrorCodesBirthDateRequired => 'A birth date is needed first.';

  @override
  String get commonErrorCodesChildIsAdult => 'This person is old enough to manage their own care.';

  @override
  String get commonErrorCodesGuardianshipExists => 'You already asked for this child at this hospital.';

  @override
  String get commonErrorCodesGuardianshipLimit =>
      'There are too many waiting requests, or this child already has four guardians.';

  @override
  String get commonErrorCodesGuardianshipNotFound => 'This request is not there any more.';

  @override
  String get commonErrorCodesGuardianshipStateInvalid => 'This request was already decided or has ended.';

  @override
  String get commonErrorCodesUnderAge => 'A parent or guardian looks after your care here.';

  @override
  String get commonErrorCodesVisitHidingInvalid => 'Only a visit of a child can be hidden from the guardians.';

  @override
  String get commonErrorCodesRateLimited => 'Too many requests. Try again in a moment.';

  @override
  String get commonErrorCodesHospitalClosedThen => 'The hospital is closed at that time. Choose another time.';

  @override
  String get commonErrorCodesPriceChanged => 'The price has changed. Check it before you send.';

  @override
  String get commonErrorCodesPriceNotConfigured => 'The hospital hasn\'t set this price yet.';

  @override
  String get commonErrorCodesClosureImpactChanged => 'The number of visits on that day has changed. Check it again.';

  @override
  String get commonErrorCodesBookingIntervalInvalid => 'Choose a future time of at most two hours.';

  @override
  String get commonErrorCodesClinicianHospitalRoleRequired => 'This doctor cannot take bookings here right now.';

  @override
  String get commonErrorCodesCancellationWindowClosed => 'The cancellation window for this appointment has closed.';

  @override
  String get commonErrorCodesVersionConflict => 'This changed meanwhile. The latest version is now shown.';

  @override
  String get commonErrorCodesBookingStateInvalid => 'This request can no longer be changed.';

  @override
  String get commonErrorCodesAppointmentStateInvalid => 'This appointment can no longer be changed.';

  @override
  String get commonErrorCodesBookingOverlap => 'You already have a waiting request at this time.';

  @override
  String get commonErrorCodesSlotUnavailable => 'This time is already taken. Please choose another.';

  @override
  String get commonErrorCodesCheckInWindowClosed =>
      'Check-in opens 30 minutes before the visit and closes when it ends.';

  @override
  String get commonErrorCodesNoShowTooEarly => 'A missed visit can be recorded 30 minutes after it ends.';

  @override
  String get commonErrorCodesNotSeenTooEarly =>
      'The consultation can still start; try again after the late-start grace.';

  @override
  String get commonErrorCodesClinicianOffShift =>
      'The doctor has no shift covering this time. Add one on the Shifts tab first, or decline.';

  @override
  String get commonErrorCodesClinicianRoleEnded => 'This doctor no longer takes consultations here.';

  @override
  String get commonErrorCodesPatientAccountInactive => 'The patient\'s account is not active.';

  @override
  String get commonErrorCodesIdempotencyConflict => 'This request was already decided by someone else.';

  @override
  String get commonErrorCodesIdempotencyKeyInvalid => 'The request could not be sent safely. Please try again.';

  @override
  String get commonErrorCodesLeaveBalanceExceeded => 'Not enough days of this leave left this year.';

  @override
  String get commonErrorCodesLeaveDatesInvalid =>
      'Choose days within one year, at most 90 days, starting no more than 30 days ago.';

  @override
  String get commonErrorCodesLeaveOverlap => 'You already have leave requested or approved on some of these days.';

  @override
  String get commonErrorCodesLeaveStateInvalid => 'This leave request can no longer be changed.';

  @override
  String get commonErrorCodesLeaveNotEmployed => 'Leave is for people employed in this organization.';

  @override
  String get commonErrorCodesLeaveDeciderInvalid => 'Only their manager or HR decides this request.';

  @override
  String get commonErrorCodesSickNoteInUse => 'This sick note is already on another leave request.';

  @override
  String get commonErrorCodesSickNoteNotFound => 'This sick note was not found among your documents.';

  @override
  String get commonErrorCodesAttendanceAlreadyIn => 'You already clocked in today.';

  @override
  String get commonErrorCodesAttendanceNotIn => 'Clock in first.';

  @override
  String get commonErrorCodesAttendanceOnLeave => 'You are on approved leave today.';

  @override
  String get commonErrorCodesAttendanceUseShift => 'You have a shift today; clock in to the shift.';

  @override
  String get commonErrorCodesClockInWindowClosed =>
      'Clock-in opens 30 minutes before the shift and closes when it ends.';

  @override
  String get commonErrorCodesAttendanceAlreadyRecorded => 'You have already clocked in to this shift.';

  @override
  String get commonErrorCodesAttendanceNotFound => 'Clock in to this shift first.';

  @override
  String get commonErrorCodesAttendanceStateInvalid => 'You have already clocked out of this shift.';

  @override
  String get commonErrorCodesRoomCheckOutRequired => 'Check out of your room first, then clock out.';

  @override
  String get commonErrorCodesShiftNotFound => 'This shift is no longer on the schedule.';

  @override
  String get commonErrorCodesHospitalInactive => 'This hospital is not active right now.';

  @override
  String get commonErrorCodesStaffRequestStateInvalid => 'This staff request can no longer be changed.';

  @override
  String get commonErrorCodesStaffRequestSelfDecision => 'HR decides this request, never the person who raised it.';

  @override
  String get commonErrorCodesStaffRequestNoteRequired => 'Say why the request is rejected.';

  @override
  String get commonErrorCodesStaffRequestDuplicate => 'You already have a waiting request of this type.';

  @override
  String get commonErrorCodesStaffRequestNotEmployed => 'Staff requests are for people employed in this organization.';

  @override
  String get commonErrorCodesMediaNotFound => 'This file is not available.';

  @override
  String get commonErrorCodesMediaSizeInvalid => 'This file is empty or larger than 10 MB.';

  @override
  String get commonErrorCodesMediaTypeInvalid => 'Only PNG, JPEG and PDF files can be added.';

  @override
  String get commonErrorCodesMediaUnavailable => 'This file has not been checked yet.';

  @override
  String get commonErrorCodesMediaUnsafe => 'This file may be harmful and was not saved.';

  @override
  String get commonErrorCodesChatAttachmentInvalid => 'This attachment cannot be used here.';

  @override
  String get commonErrorCodesChatNoActiveRecipient => 'Nobody in this conversation can receive messages now.';

  @override
  String get commonErrorCodesChatNotAtHospital => 'You are not part of this hospital.';

  @override
  String get commonErrorCodesStaffClockInRequired => 'Clock in to your shift first.';

  @override
  String get commonErrorCodesCoverageWindowClosed => 'This room is not yours at this time.';

  @override
  String get commonErrorCodesRoomOccupiedByStaff => 'Another clinician is still in this room.';

  @override
  String get commonErrorCodesCoverageStateInvalid => 'This room has already been checked in or out.';

  @override
  String get commonErrorCodesRoomInactive => 'This room is not in use.';

  @override
  String get commonErrorCodesRoomCoverageRequired => 'Check in to your room first.';

  @override
  String get commonErrorCodesRoomOccupiedByPatient => 'Finish the visit already open in this room first.';

  @override
  String get commonErrorCodesSessionStartWindowClosed => 'This visit can\'t be started now.';

  @override
  String get commonErrorCodesSessionAlreadyExists => 'This visit has already started.';

  @override
  String get commonErrorCodesSessionStateInvalid => 'This visit is already finished.';

  @override
  String get commonErrorCodesSessionHandoverRequired => 'Finish the visit or hand it over before leaving the room.';

  @override
  String get commonErrorCodesSuccessorRoomCoverageRequired => 'The other doctor has to check in to this room first.';

  @override
  String get commonErrorCodesSuccessorNotFree =>
      'This doctor is not free now: in another room or visit, not at work, or not on the care team.';

  @override
  String get commonErrorCodesTakeoverAlreadyWaiting => 'Another doctor was already asked. Withdraw that request first.';

  @override
  String get commonErrorCodesTakeoverNotFound => 'This request is no longer waiting.';

  @override
  String get commonErrorCodesTakeoverNotNeeded =>
      'The planned time in this room is over. The next doctor can check in to the room and get the visit.';

  @override
  String get commonErrorCodesTakeoverStateInvalid => 'This request is no longer waiting.';

  @override
  String get commonErrorCodesTreatmentTypeInactive => 'This treatment is no longer offered.';

  @override
  String get commonErrorCodesSessionNotCompleted => 'Finish the visit before prescribing.';

  @override
  String get commonErrorCodesPrescriptionDuplicateMedicine => 'This medicine is already on the prescription.';

  @override
  String get commonErrorCodesMedicineNotAuthorizedAtHospital => 'This medicine can\'t be prescribed at this hospital.';

  @override
  String get commonErrorCodesPrescriptionStateInvalid => 'This prescription can\'t be changed any more.';

  @override
  String get commonErrorCodesLicenceRequired =>
      'Semi-controlled medicines need a valid licence that allows them. Ask HR.';

  @override
  String get commonErrorCodesMedicineControlled => 'Only possible on the Ministry of Health\'s own form.';

  @override
  String get commonErrorCodesPickupAlreadyAttended => 'This patient is being served at a pharmacy now.';

  @override
  String get commonErrorCodesPrescriptionAllergy =>
      'Not saved: a medicine matches an allergy. Write why it is still needed, or change it.';

  @override
  String get commonErrorCodesAllergyExists => 'This allergy is already recorded.';

  @override
  String get commonErrorCodesAllergyActive => 'This patient has an active allergy. The latest list is now shown.';

  @override
  String get commonErrorCodesAllergyClosed => 'This allergy was already closed.';

  @override
  String get commonErrorCodesAllergyLimitReached => 'This patient already has 100 allergies recorded.';

  @override
  String get commonErrorCodesAllergyNotFound => 'This allergy was not found.';

  @override
  String get commonErrorCodesAllergyInvalid => 'Choose one ingredient or group, or write a name.';

  @override
  String get commonErrorCodesIngredientNotFound => 'This is no longer on the hospital\'s list. Choose another.';

  @override
  String get commonErrorCodesTestOrderDuplicate => 'This test is already ordered for this visit and is not done yet.';

  @override
  String get commonErrorCodesTestOrderNotFound => 'This test was not found.';

  @override
  String get commonErrorCodesTestOrderStateInvalid => 'This test changed meanwhile. The latest is now shown.';

  @override
  String get commonErrorCodesTestResultReviewed => 'Another doctor already reviewed this result.';

  @override
  String get commonErrorCodesTestTypeInactive => 'A chosen test is no longer offered. Remove it, or choose another.';

  @override
  String get commonErrorCodesTestTypeNotFound => 'This test is no longer on the list.';

  @override
  String get commonErrorCodesShiftOverlap => 'This person already has a shift that overlaps this time.';

  @override
  String get commonErrorCodesShiftIntervalInvalid => 'A shift must start in the future and last at most 24 hours.';

  @override
  String get commonErrorCodesShiftStarted => 'This shift has already started, so it stays on record.';

  @override
  String get commonErrorCodesShiftInUse => 'Visits or room cover are booked in this shift. Move or cancel them first.';

  @override
  String get commonErrorCodesClinicianNotFound => 'This person is not an active doctor or nurse.';

  @override
  String get commonErrorCodesSignInAgain => 'Sign in again to save your data.';

  @override
  String get commonErrorCodesPrivacyRequestAlreadyWaiting =>
      'You already have a request of this kind. You can send another after the answer.';

  @override
  String get commonErrorCodesPrivacyRequestStateInvalid => 'This request was already answered or withdrawn.';

  @override
  String get commonErrorCodesSignUpRequired =>
      'This sign-in has no CareTrack account yet. Finish signing up to use the app.';

  @override
  String get commonErrorCodesSignUpAlreadyDone => 'This sign-in already has a CareTrack account.';

  @override
  String get commonErrorCodesInvitationEmailUnverified => 'Verify your email from your inbox, then sign in again.';

  @override
  String get commonErrorCodesResidenceCityInvalid => 'Choose a city in the country you live in.';

  @override
  String get commonErrorCodesHospitalNotFound => 'This hospital is no longer available. Please choose another.';

  @override
  String get documentNavDocuments => 'Documents';

  @override
  String get documentNavVisits => 'Visits';

  @override
  String get documentMyDocumentsTitle => 'Documents';

  @override
  String get documentMyDocumentsSubtitle => 'Reports, certificates and letters your care team issued.';

  @override
  String get documentMyDocumentsEmpty => 'No documents yet.';

  @override
  String get documentMyDocumentsEmptyHint => 'Documents your doctor or nurse issues after a visit appear here.';

  @override
  String documentIssuedBy(Object name) {
    return 'Issued by $name';
  }

  @override
  String get documentVisitsTitle => 'My visits';

  @override
  String get documentVisitsSubtitle =>
      'Your visits here and the documents written for them. Write documents on the web.';

  @override
  String get documentVisitsEmpty => 'No visits yet.';

  @override
  String get documentVisitsEmptyHint => 'Visits booked with you at this hospital show here.';

  @override
  String get documentVisitDocuments => 'Documents of this visit';

  @override
  String get documentNoDocuments => 'No documents for this visit yet.';

  @override
  String get documentNotArrived => 'Documents can be written once the patient has arrived.';

  @override
  String documentRestLine(Object from, Object to) {
    return 'Rest from $from to $to';
  }

  @override
  String get documentUseForLeave => 'Use for my leave';

  @override
  String get documentUseForLeaveHint =>
      'Ask for sick leave where you work with this note attached. Your employer sees who issued it and the days, never its content.';

  @override
  String get documentKindsSickLeave => 'Sick leave';

  @override
  String get documentKindsMedicalReport => 'Medical report';

  @override
  String get documentKindsAttendanceCertificate => 'Attendance certificate';

  @override
  String get documentKindsFitnessCertificate => 'Fitness certificate';

  @override
  String get documentKindsReferralNote => 'Referral note';

  @override
  String get documentKindsGeneralLetter => 'Letter';

  @override
  String get familyTitle => 'My family';

  @override
  String get familySubtitle => 'Look after the care of your children, and say whom the hospital can call.';

  @override
  String familyForPerson(Object name) {
    return 'For: $name';
  }

  @override
  String get familyMe => 'Me';

  @override
  String get familyWhoTitle => 'Who are these pages for?';

  @override
  String familyActingFor(Object name, Object age) {
    return 'You are looking after $name, $age';
  }

  @override
  String get familyBackToMe => 'Back to me';

  @override
  String familyCareOf(Object name) {
    return 'Care of $name';
  }

  @override
  String get familyChildrenTitle => 'Children';

  @override
  String get familyAdd => 'Add a child';

  @override
  String get familyAddHospital => 'Add a hospital';

  @override
  String get familyOpen => 'Open';

  @override
  String get familyOpenNow => 'Open now';

  @override
  String get familyStop => 'Stop looking after';

  @override
  String get familyWithdraw => 'Withdraw';

  @override
  String get familyStopTitle => 'Stop looking after this child?';

  @override
  String familyStopMessage(Object name, Object hospital) {
    return 'You will no longer see the care of $name at $hospital. To come back, the hospital has to check your papers again.';
  }

  @override
  String get familyWithdrawTitle => 'Withdraw this request?';

  @override
  String familyWithdrawMessage(Object name) {
    return 'The hospital will no longer check your request for $name.';
  }

  @override
  String get familyStopped => 'Done. You can add the child again any time.';

  @override
  String get familyEmptyTitle => 'No children yet';

  @override
  String get familyEmptyHint => 'Add a child to book and follow their care.';

  @override
  String familyWaiting(Object hospital) {
    return 'Bring your ID and the birth certificate or court paper to the reception of $hospital.';
  }

  @override
  String familyAskHospital(Object hospital) {
    return 'Ask $hospital if you have questions.';
  }

  @override
  String familyUntil(Object day) {
    return 'You can look after this child until $day.';
  }

  @override
  String get familyAccessEnded => 'You can no longer act for this child. These are your own pages.';

  @override
  String get familyNoHospitalHint => 'Add a hospital for this child in My family.';

  @override
  String get familyAddLead =>
      'The hospital checks your ID and the birth certificate or court paper before you see anything.';

  @override
  String familyHospitalTitle(Object name) {
    return 'Add a hospital for $name';
  }

  @override
  String get familyChildName => 'Child\'s full name';

  @override
  String get familyChildNameHint => 'As on the birth certificate';

  @override
  String get familyBirthDate => 'Birth date';

  @override
  String get familyGender => 'Gender';

  @override
  String get familyRelationship => 'You are the';

  @override
  String get familyHospital => 'Hospital';

  @override
  String get familyHospitalPlaceholder => 'Type to find a hospital';

  @override
  String get familySend => 'Send request';

  @override
  String familySent(Object hospital) {
    return 'Sent. Bring your papers to the reception of $hospital.';
  }

  @override
  String get familyKinTitle => 'Next of kin';

  @override
  String get familyKinLeadMe => 'Whom should the hospital call about you?';

  @override
  String familyKinLeadChild(Object name) {
    return 'Whom should the hospital call about $name?';
  }

  @override
  String get familyKinName => 'Name';

  @override
  String get familyKinRelationship => 'Relationship';

  @override
  String get familyKinRelationshipHint => 'For example brother or friend';

  @override
  String get familyKinPhone => 'Mobile number';

  @override
  String get familyKinPhoneHint => 'With the country code, for example +97333123456';

  @override
  String get familyKinPhoneInvalid => 'Start with + and the country code, digits only.';

  @override
  String get familySave => 'Save';

  @override
  String get familySaved => 'Saved.';

  @override
  String get familyBirthTitle => 'When were you born?';

  @override
  String get familyBirthLead =>
      'We need your birth date before you use CareTrack for your own care. It can be entered once; afterwards only your hospital can correct it.';

  @override
  String get familyBirthChoose => 'Choose your birth date';

  @override
  String get familyBirthSave => 'Save and continue';

  @override
  String get familyBirthConfirmTitle => 'Is this your birth date?';

  @override
  String familyBirthConfirmMessage(Object day) {
    return 'You entered $day. You cannot change it yourself afterwards.';
  }

  @override
  String get familyBirthConfirm => 'Yes, save it';

  @override
  String get familyBirthChange => 'No, change it';

  @override
  String get familyUnderAgeTitle => 'A parent or guardian looks after your care here';

  @override
  String familyUnderAgeLead(Object age) {
    return 'CareTrack is for people from $age years. Your parent or guardian can add you in their own account and bring their papers to the hospital\'s reception.\n\nIs your birth date wrong? Ask the reception of your hospital to correct it.';
  }

  @override
  String get familyUnderAgeSignUp =>
      'You are too young for your own account, and nothing was saved. Your parent or guardian can add you in their own account and bring their papers to the hospital\'s reception.';

  @override
  String filePicture(Object number, Object count) {
    return 'Picture $number of $count';
  }

  @override
  String get fileLoading => 'Loading the picture';

  @override
  String get fileBroken => 'This picture cannot be shown.';

  @override
  String get fileSavePdf => 'Save PDF';

  @override
  String get fileSave => 'Save';

  @override
  String get fileSaved => 'File saved.';

  @override
  String guardianChild(Object age) {
    return 'Child, $age';
  }

  @override
  String get guardianContacts => 'Whom to call';

  @override
  String get guardianNoGuardians => 'No guardian is confirmed at this hospital.';

  @override
  String get guardianNextOfKin => 'Next of kin';

  @override
  String get guardianNoNextOfKin => 'No next of kin was named.';

  @override
  String get guardianNoPhone => 'no phone number';

  @override
  String get guardianHide => 'Hide from guardians';

  @override
  String get guardianHideTitle => 'Hide this visit from the guardians?';

  @override
  String get guardianHideMessage =>
      'They still see that there was an appointment, but not its summary, results, prescriptions or documents, and get no news about it. Allergies always stay visible, for the child’s safety. Only the care team sees the reason.';

  @override
  String get guardianHideReason => 'Reason, for the care team only';

  @override
  String guardianHidden(Object reason) {
    return 'Hidden from the guardians: $reason';
  }

  @override
  String get guardianHiddenDone => 'The guardians no longer see what was written in this visit.';

  @override
  String get guardianShow => 'Show to guardians';

  @override
  String get guardianShowTitle => 'Show this visit to the guardians?';

  @override
  String get guardianShowMessage => 'They will see the visit and everything that belongs to it.';

  @override
  String get guardianShown => 'The guardians see this visit again.';

  @override
  String get guardianWebsiteOnly => 'Open the CareTrack website to check this request.';

  @override
  String get historySection => 'History';

  @override
  String get historyOpen => 'Open history';

  @override
  String get historyEmpty => 'No history recorded yet';

  @override
  String get historyAdd => 'Add to history';

  @override
  String get historyAdded => 'Added to the history.';

  @override
  String get historyKind => 'Whose history?';

  @override
  String get historyCondition => 'Condition';

  @override
  String get historyDescription => 'Details (optional)';

  @override
  String get historyStatus => 'Status';

  @override
  String get historyOnset => 'Since (optional)';

  @override
  String get historyNoOnset => 'Not known';

  @override
  String get historyRelative => 'Relative';

  @override
  String historySince(Object day) {
    return 'Since $day';
  }

  @override
  String historyRecorded(Object day) {
    return 'Recorded $day';
  }

  @override
  String historyReported(Object day) {
    return 'Reported $day';
  }

  @override
  String get historyKindsMedical => 'Patient';

  @override
  String get historyKindsFamily => 'Family';

  @override
  String get historyHeadingsMedical => 'Medical history';

  @override
  String get historyHeadingsFamily => 'Family history';

  @override
  String get historyRelativesParent => 'Parent';

  @override
  String get historyRelativesSibling => 'Sibling';

  @override
  String get historyRelativesChild => 'Child';

  @override
  String get historyRelativesGrandparent => 'Grandparent';

  @override
  String get historyRelativesOther => 'Other relative';

  @override
  String get homeGreeting => 'Hello';

  @override
  String homeGreeting2(Object name) {
    return 'Hello, $name';
  }

  @override
  String get homeSubtitle => 'Here is where things stand today.';

  @override
  String get homeOpenRequests => 'Waiting';

  @override
  String get homeUpcoming => 'Upcoming';

  @override
  String get homeCompleted => 'Completed';

  @override
  String get homeNextVisit => 'Next visit';

  @override
  String get homeNoNextVisit => 'No visit booked';

  @override
  String get homeNoNextVisitHint => 'Request a time with a doctor and it will appear here once confirmed.';

  @override
  String get homeJourney => 'Visit journey';

  @override
  String get hospitalNearTitle => 'Hospitals near you';

  @override
  String get hospitalNearSubtitle =>
      'Hospitals and clinics in your city first, then those serving it. See who is open now before you go.';

  @override
  String get hospitalFilterLabel => 'Opening';

  @override
  String get hospitalAll => 'All';

  @override
  String hospitalClosesAt(Object time) {
    return 'Closes at $time';
  }

  @override
  String hospitalOpensAt(Object when) {
    return 'Opens $when';
  }

  @override
  String get hospitalToday => 'today';

  @override
  String get hospitalEmptyTitle => 'No hospital matches';

  @override
  String get hospitalEmptyHint => 'Try another filter, or ask your hospital to record where you live.';

  @override
  String get hospitalFindTitle => 'Find a hospital';

  @override
  String get hospitalFindSubtitle =>
      'Choose a country and a city to see the hospitals and clinics there, whether they are open now, and whether a visit is free.';

  @override
  String get hospitalCountry => 'Country';

  @override
  String get hospitalAnyCountry => 'Any country';

  @override
  String get hospitalCity => 'City';

  @override
  String get hospitalAnyCity => 'Any city in this country';

  @override
  String get hospitalTypeLabel => 'Public or private';

  @override
  String get hospitalPublicAndPrivate => 'Public and private';

  @override
  String get hospitalFindEmpty => 'No hospital matches these filters.';

  @override
  String get hospitalFindEmptyHint => 'Try another city or turn off a filter.';

  @override
  String get hospitalSignInToBook => 'Sign in to book a visit';

  @override
  String get leaveNav => 'Leave';

  @override
  String get leaveNavRequests => 'Leave requests';

  @override
  String get leaveTitle => 'My leave';

  @override
  String get leaveSubtitle => 'Your leave this year, and asking for more. Your manager or HR decides.';

  @override
  String get leaveNotEmployed => 'Leave is for people employed in this organization.';

  @override
  String get leaveNoTypes => 'Your organization has no leave types yet. HR adds them.';

  @override
  String leaveAllowed(Object days) {
    return '$days days a year';
  }

  @override
  String get leaveNoLimit => 'No limit';

  @override
  String leaveTaken(Object days) {
    return '$days taken';
  }

  @override
  String leaveWaiting(Object days) {
    return '$days waiting';
  }

  @override
  String leaveLeft(Object days) {
    return '$days left';
  }

  @override
  String get leavePaid => 'Paid';

  @override
  String get leaveUnpaid => 'Unpaid';

  @override
  String get leaveAskTitle => 'Ask for leave';

  @override
  String get leaveType => 'Leave type';

  @override
  String get leaveStart => 'First day';

  @override
  String get leaveEnd => 'Last day';

  @override
  String get leaveReason => 'Reason (optional)';

  @override
  String get leaveChooseDay => 'Choose a day';

  @override
  String leaveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get leaveTooLong => 'At most 90 days at a time.';

  @override
  String get leaveOneYear => 'Keep the first and last day in the same year.';

  @override
  String leaveNotEnough(Object left) {
    return 'Only $left days of this leave left this year.';
  }

  @override
  String get leaveAsk => 'Ask for leave';

  @override
  String get leaveAsked => 'Your request was sent to your manager.';

  @override
  String leaveSickNoteAttached(Object hospital, Object doctor) {
    return 'Sick note from $hospital, by $doctor';
  }

  @override
  String get leaveSickNoteHint => 'Your employer sees who issued it and the days, never its content.';

  @override
  String get leaveRemoveSickNote => 'Remove';

  @override
  String get leaveMineTitle => 'My requests';

  @override
  String get leaveNoRequests => 'No leave asked for this year.';

  @override
  String get leaveToDecideTitle => 'To decide';

  @override
  String get leaveToDecideLead => 'Requests from the people who report to you.';

  @override
  String get leaveApprove => 'Approve';

  @override
  String get leaveReject => 'Reject';

  @override
  String get leaveCancel => 'Cancel';

  @override
  String leaveApproved(Object name) {
    return '$name\'s leave approved.';
  }

  @override
  String leaveRejected(Object name) {
    return '$name\'s leave rejected.';
  }

  @override
  String get leaveCancelled => 'Leave cancelled.';

  @override
  String get leaveRejectTitle => 'Reject this leave?';

  @override
  String leaveRejectMessage(Object name, Object days) {
    return '$name asked for $days. Say why it is rejected.';
  }

  @override
  String get leaveRejectReason => 'Why';

  @override
  String get leaveCancelTitle => 'Cancel this leave?';

  @override
  String leaveCancelMessage(Object days) {
    return 'The $days go back to the balance.';
  }

  @override
  String leaveDecidedBy(Object name) {
    return 'By $name';
  }

  @override
  String leaveSickNote(Object hospital, Object doctor) {
    return 'Sick note: $hospital · $doctor';
  }

  @override
  String get leaveRequestsTitle => 'Leave requests';

  @override
  String get leaveRequestsSubtitle => 'Everyone\'s leave in the organization. Approve or reject what is waiting.';

  @override
  String get leaveStatus => 'Status';

  @override
  String get leaveAll => 'All';

  @override
  String get leaveRequestsEmpty => 'No leave requests here';

  @override
  String get leaveRequestsEmptyHint => 'Try another status.';

  @override
  String get licenceTitle => 'Professional licence';

  @override
  String get licenceNone => 'No licence entered yet.';

  @override
  String get licenceNumber => 'Licence number';

  @override
  String get licenceIssuedOn => 'Issued on';

  @override
  String get licenceExpiresOn => 'Last day';

  @override
  String get licenceMayPrescribe => 'May prescribe semi-controlled medicines';

  @override
  String get licenceMayNotPrescribe => 'May not prescribe semi-controlled medicines';

  @override
  String get licenceAskHr => 'HR enters and renews it.';

  @override
  String get licenceWebsiteOnly => 'Open the CareTrack website to see the licences.';

  @override
  String get myVisitTitle => 'Visit';

  @override
  String get myVisitOpen => 'See this visit';

  @override
  String get myVisitInProgress => 'This visit is in progress. The summary appears here when it ends.';

  @override
  String get myVisitNotStarted => 'This visit has not started yet.';

  @override
  String get myVisitDoctor => 'Doctor';

  @override
  String get myVisitHospital => 'Hospital';

  @override
  String get myVisitRoom => 'Room';

  @override
  String get myVisitTime => 'Time';

  @override
  String get myVisitSummary => 'Doctor\'s summary';

  @override
  String get myVisitTreatments => 'Treatments';

  @override
  String get myVisitNoTreatments => 'No treatments were recorded';

  @override
  String get myVisitOpenDocuments => 'Open documents';

  @override
  String get notificationTitle => 'Notifications';

  @override
  String get notificationEmpty => 'Nothing new';

  @override
  String get notificationEmptyHint => 'Updates about your bookings, visits and requests appear here.';

  @override
  String get notificationMarkAllRead => 'Mark all as read';

  @override
  String get notificationOpenInbox => 'Open notifications';

  @override
  String get notificationUnread => 'Unread';

  @override
  String get notificationStillSending =>
      'Something is still being saved. Open this from your notifications when it is done.';

  @override
  String get notificationPreferencesTitle => 'Notifications';

  @override
  String get notificationPreferencesHint => 'Choose how each kind of news reaches you. Your inbox always keeps a copy.';

  @override
  String get notificationPreferencesProviderNote =>
      'In the app works now. Push works for visit reminders, which the mobile app shows as alerts of the phone. Other push choices and email are saved for when they are connected.';

  @override
  String get notificationInApp => 'In the app';

  @override
  String get notificationPush => 'Push';

  @override
  String get notificationEmail => 'Email';

  @override
  String get notificationQuietHoursOn => 'Use quiet hours';

  @override
  String get notificationQuietHoursHint =>
      'During quiet hours nothing pops up; your inbox still fills. Times follow the hospital clock.';

  @override
  String get notificationQuietStart => 'From';

  @override
  String get notificationQuietEnd => 'To';

  @override
  String get notificationPreferencesSave => 'Save notification settings';

  @override
  String get notificationPreferencesSaved => 'Notification settings saved.';

  @override
  String get notificationTypeLabelsBookingConfirmed => 'Booking confirmed';

  @override
  String get notificationTypeLabelsBookingRejected => 'Booking declined';

  @override
  String get notificationTypeLabelsAppointmentCancelled => 'Appointment cancelled';

  @override
  String get notificationTypeLabelsVisitCancelled => 'Visit cancelled by the hospital';

  @override
  String get notificationTypeLabelsVisitCancelledAsAsked => 'Visit cancelled as you asked';

  @override
  String get notificationTypeLabelsPrescriptionReady => 'New prescription';

  @override
  String get notificationTypeLabelsPrescriptionCancelled => 'Prescription cancelled';

  @override
  String get notificationTypeLabelsPaymentRecorded => 'Payment recorded';

  @override
  String get notificationTypeLabelsRefundRecorded => 'Refund recorded';

  @override
  String get notificationTypeLabelsLeaveApproved => 'Leave approved';

  @override
  String get notificationTypeLabelsLeaveRejected => 'Leave declined';

  @override
  String get notificationTypeLabelsStaffRequestApproved => 'HR request approved';

  @override
  String get notificationTypeLabelsStaffRequestRejected => 'HR request declined';

  @override
  String get notificationTypeLabelsPayslipApproved => 'Payslip approved';

  @override
  String get notificationTypeLabelsChatMessage => 'New message';

  @override
  String get notificationTypeLabelsTestResultSent => 'Test result to review';

  @override
  String get notificationTypeLabelsTestResultUrgent => 'Urgent test result';

  @override
  String get notificationTypeLabelsTestStopped => 'Test could not be done';

  @override
  String get notificationTypeLabelsTestResultReviewed => 'Your result is ready';

  @override
  String get notificationTypeLabelsTakeoverAsked => 'Asked to take over a visit';

  @override
  String get notificationTypeLabelsTakeoverAccepted => 'Visit taken over';

  @override
  String get notificationTypeLabelsTakeoverDeclined => 'Takeover declined';

  @override
  String get notificationTypeLabelsPrivacyRequestReceived => 'New privacy request';

  @override
  String get notificationTypeLabelsPrivacyRequestDue => 'Privacy request due soon';

  @override
  String get notificationTypeLabelsPrivacyRequestAnswered => 'Privacy request answered';

  @override
  String get notificationTypeLabelsGuardianshipAsked => 'New request for a child';

  @override
  String get notificationTypeLabelsGuardianshipDecided => 'Request for a child answered';

  @override
  String get notificationTypeLabelsGuardianshipEnded => 'Access to a child\'s care ended';

  @override
  String get notificationTypeLabelsChildGrowsUp => 'A child is growing up';

  @override
  String get notificationTypeLabelsLicenceExpiresSoon => 'Your licence ends soon';

  @override
  String get notificationTypeLabelsLicenceExpired => 'Your licence ended';

  @override
  String get notificationTypeLabelsStaffLicenceExpiresSoon => 'Somebody\'s licence ends soon';

  @override
  String get notificationTypeLabelsStaffLicenceExpired => 'Somebody\'s licence ended';

  @override
  String get notificationActionLabelsAppointment => 'View appointment';

  @override
  String get notificationActionLabelsBooking => 'View booking';

  @override
  String get notificationActionLabelsPrescription => 'View prescription';

  @override
  String get notificationActionLabelsTestOrder => 'View test';

  @override
  String get notificationActionLabelsTestResult => 'View result';

  @override
  String get notificationActionLabelsVisit => 'Open visit';

  @override
  String get notificationActionLabelsPayment => 'View receipt';

  @override
  String get notificationActionLabelsRefund => 'View payments';

  @override
  String get notificationActionLabelsLeaveRequest => 'View leave';

  @override
  String get notificationActionLabelsStaffRequest => 'View request';

  @override
  String get notificationActionLabelsPayslips => 'View payslips';

  @override
  String get notificationActionLabelsMyData => 'Open My data';

  @override
  String get notificationActionLabelsMyFamily => 'Open My family';

  @override
  String get notificationActionLabelsMyLicence => 'View licence';

  @override
  String get notificationActionLabelsChatConversation => 'Open conversation';

  @override
  String get payslipNav => 'Payslips';

  @override
  String get payslipTitle => 'My payslips';

  @override
  String get payslipSubtitle => 'Your pay each month, once HR approves it.';

  @override
  String get payslipEmptyTitle => 'No payslips yet';

  @override
  String get payslipEmptyHint => 'They appear here after HR approves a month\'s payroll.';

  @override
  String get payslipNet => 'Net pay';

  @override
  String get payslipBasic => 'Basic';

  @override
  String get payslipAllowances => 'Allowances';

  @override
  String get payslipDeductions => 'Deductions';

  @override
  String get payslipAdjustments => 'Adjustments';

  @override
  String get payslipLines => 'Details';

  @override
  String payslipDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return '$_temp0';
  }

  @override
  String payslipUnpaidLeave(Object days) {
    return 'Unpaid leave: $days';
  }

  @override
  String payslipAbsent(Object days) {
    return 'Absent: $days';
  }

  @override
  String get pickerDone => 'Done';

  @override
  String get pickerCancel => 'Cancel';

  @override
  String get pickerPreviousMonth => 'Previous month';

  @override
  String get pickerNextMonth => 'Next month';

  @override
  String get pickerPickerStyle => 'Picker style';

  @override
  String get pickerPickerStyleHint => 'How date and time pickers look for you, on every device you sign in on.';

  @override
  String get pickerSaved => 'Picker style saved.';

  @override
  String get pickerDeviceDefault => 'Device default';

  @override
  String get pickerDeviceDefaultHint => 'Follow this phone';

  @override
  String get pickerLabel => 'Android';

  @override
  String get pickerLabel2 => 'Smooth';

  @override
  String get pickerHint => 'Scrolling wheels';

  @override
  String get pickerHint2 => 'Material calendar and clock';

  @override
  String get pickerHint3 => 'CareTrack\'s animated calendar';

  @override
  String get prescriptionTitle => 'Prescriptions';

  @override
  String get prescriptionOne => 'Prescription';

  @override
  String get prescriptionVisitNotFinished => 'You can prescribe once the visit is finished.';

  @override
  String get prescriptionNothingPrescribed => 'Nothing prescribed yet';

  @override
  String get prescriptionPrescribe => 'Prescribe';

  @override
  String prescriptionMedicineNumber(Object number) {
    return 'Medicine $number';
  }

  @override
  String get prescriptionMedicine => 'Medicine';

  @override
  String get prescriptionChooseMedicine => 'Choose a medicine';

  @override
  String get prescriptionAlreadyOnList => 'This medicine is already on the prescription.';

  @override
  String get prescriptionDose => 'Dose';

  @override
  String get prescriptionRoute => 'How to take it';

  @override
  String get prescriptionFrequency => 'How often';

  @override
  String get prescriptionDays => 'Days';

  @override
  String prescriptionDaysRule(Object maxDays) {
    return 'From 1 to $maxDays';
  }

  @override
  String get prescriptionAmount => 'Amount';

  @override
  String get prescriptionAmountRule => 'More than 0, up to 3 decimals';

  @override
  String get prescriptionAddMedicine => 'Add medicine';

  @override
  String get prescriptionRemoveMedicine => 'Remove this medicine';

  @override
  String get prescriptionCheckList => 'Check the list';

  @override
  String get prescriptionConfirmTitle => 'Check and confirm';

  @override
  String get prescriptionConfirmHint => 'The patient is notified when you prescribe.';

  @override
  String get prescriptionChange => 'Change the list';

  @override
  String get prescriptionPrescribed => 'Prescription saved. The patient was notified.';

  @override
  String get prescriptionPrescribedWithPaper =>
      'Prescription saved. The patient was notified. Print the page to sign from the CareTrack website.';

  @override
  String get prescriptionPrintOnWebsite => 'Print the page to sign from the CareTrack website.';

  @override
  String get prescriptionSemiControlledNote =>
      'Given for at most one month at a time. The patient needs their ID card and the signed paper.';

  @override
  String get prescriptionBirthDateNeeded =>
      'A semi-controlled medicine needs the date of birth. Ask the reception to add it.';

  @override
  String get prescriptionControlledRefused => 'Prescribe this medicine on the Ministry of Health\'s own form.';

  @override
  String get prescriptionAlreadySaved => 'This was already saved. Check the list.';

  @override
  String get prescriptionCancel => 'Cancel prescription';

  @override
  String get prescriptionCancelTitle => 'Cancel this prescription';

  @override
  String get prescriptionCancelHint => 'The patient is told not to collect it. This cannot be undone.';

  @override
  String get prescriptionReason => 'Reason';

  @override
  String get prescriptionCancelled => 'Prescription cancelled.';

  @override
  String prescriptionCancelReason(Object reason) {
    return 'Reason: $reason';
  }

  @override
  String get prescriptionMySubtitle => 'What was prescribed, how to take it and what is left to collect.';

  @override
  String get prescriptionNoPrescriptions => 'No prescriptions yet';

  @override
  String get prescriptionOpenMine => 'Open prescriptions';

  @override
  String get prescriptionDoctor => 'Doctor';

  @override
  String get prescriptionHospital => 'Hospital';

  @override
  String get prescriptionDate => 'Date';

  @override
  String get prescriptionMedicines => 'Medicines';

  @override
  String prescriptionDuration(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'For $days days', one: 'For 1 day');
    return '$_temp0';
  }

  @override
  String prescriptionCollected(Object collected, Object left) {
    return 'Collected: $collected · Left: $left';
  }

  @override
  String get prescriptionPatientHintsIssued => 'Ready to collect at a pharmacy of the hospital. Bring your ID.';

  @override
  String get prescriptionPatientHintsPartiallyCollected =>
      'Some medicine is left to collect at a pharmacy of the hospital. Bring your ID.';

  @override
  String get prescriptionPatientHintsCancelled => 'Cancelled by your doctor. Do not collect it.';

  @override
  String get prescriptionSemiControlledHint =>
      'Collect it at a pharmacy of the hospital. Bring your ID card and the signed paper from your doctor.';

  @override
  String get prescriptionAmount2 => 'Nothing today';

  @override
  String prescriptionAmount3(Object amount) {
    return '$amount can be collected now';
  }

  @override
  String prescriptionRestOn(Object day) {
    return 'The rest from $day';
  }

  @override
  String get prescriptionFormsTablet => 'Tablet';

  @override
  String get prescriptionFormsCapsule => 'Capsule';

  @override
  String get prescriptionFormsLiquid => 'Liquid';

  @override
  String get prescriptionFormsInjection => 'Injection';

  @override
  String get prescriptionFormsCream => 'Cream';

  @override
  String get prescriptionFormsInhaler => 'Inhaler';

  @override
  String get prescriptionFormsPatch => 'Patch';

  @override
  String get prescriptionFormsOther => 'Other';

  @override
  String get privacyTitle => 'My data';

  @override
  String privacyTitleOf(Object name) {
    return 'Data of $name';
  }

  @override
  String get privacyProfileTitle => 'Privacy';

  @override
  String get privacyProfileBody => 'See how your data is used, save a copy, or ask for a correction.';

  @override
  String get privacyNoticeTitle => 'Privacy notice';

  @override
  String get privacyAnswersFor => 'Who answers for your data';

  @override
  String get privacyRead => 'I have read this';

  @override
  String get privacyEnglish => 'English';

  @override
  String get privacyCopyTitle => 'A copy of your data';

  @override
  String get privacyCopyBody =>
      'Everything a hospital holds about you in CareTrack, with your files, in one ZIP. You may have to sign in again first, so nobody else can take it from your phone. The file is not locked: keep it somewhere only you can open.';

  @override
  String get privacyNotPatient => 'You are not a patient at a hospital here, so there is no medical record to copy.';

  @override
  String get privacySave => 'Save';

  @override
  String get privacySaved => 'Your copy is saved.';

  @override
  String get privacyOtherAccount => 'That was another account. Sign in again with your own.';

  @override
  String get privacyAskTitle => 'Ask about your data';

  @override
  String get privacyOrganization => 'Who to ask';

  @override
  String get privacyKind => 'What do you need?';

  @override
  String get privacyDetails => 'Details';

  @override
  String get privacyDetailsHint => 'For example what is wrong and what it should be.';

  @override
  String get privacyStopUseHint =>
      'Medical records must be kept for at least 10 years, so they cannot be deleted. Other uses can be stopped.';

  @override
  String get privacySend => 'Send request';

  @override
  String get privacySent => 'Your request was sent. You get the answer here.';

  @override
  String get privacyMineTitle => 'Your requests';

  @override
  String get privacyEmpty => 'No requests yet';

  @override
  String get privacyEmptyHint => 'What you ask above shows here with its answer.';

  @override
  String privacyAsked(Object organization, Object when) {
    return '$organization · Asked $when';
  }

  @override
  String privacyDue(Object when) {
    return 'Answer by $when';
  }

  @override
  String privacyAnsweredBy(Object name) {
    return 'By $name';
  }

  @override
  String get privacyComplain =>
      'Not satisfied? You can complain to the Personal Data Protection Authority at www.pdp.gov.bh.';

  @override
  String get privacyWithdraw => 'Withdraw';

  @override
  String get privacyWithdrawTitle => 'Withdraw this request?';

  @override
  String get privacyWithdrawBody => 'Nobody will answer it. You can send a new one later.';

  @override
  String get privacyWithdrawn => 'Request withdrawn.';

  @override
  String get privacyAnswerOnWebsite => 'Open the CareTrack website to answer privacy requests.';

  @override
  String get privacyKindsCorrection => 'Correct my details';

  @override
  String get privacyKindsStopUse => 'Stop a use of my data';

  @override
  String get privacyKindsProblem => 'Report a privacy problem';

  @override
  String get profileViewProfile => 'My profile';

  @override
  String get profileTitle => 'My profile';

  @override
  String get profileSubtitle => 'Your CareTrack account, where you are registered, and your preferences.';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileAccountType => 'Account type';

  @override
  String get profileHospitalsTitle => 'Where you are registered';

  @override
  String get profileOrganizationsTitle => 'Organizations you work for';

  @override
  String get profileNoPlaces => 'You are not registered at a hospital yet.';

  @override
  String get profilePreferencesTitle => 'Preferences';

  @override
  String get profileTheme => 'Light or dark theme';

  @override
  String get profileThemeHint => 'Your choice is kept on this device.';

  @override
  String get profileSecurityTitle => 'Sign-in and security';

  @override
  String get profileSecurityBody => 'Change your password, email or phone number in your CareTrack sign-in account.';

  @override
  String get profileCopyLink => 'Copy the sign-in account link';

  @override
  String get profileLinkCopied => 'Link copied. Open it in your browser.';

  @override
  String get searchSelectSearch => 'Type to search';

  @override
  String get searchSelectEmpty => 'Nothing matches.';

  @override
  String get shiftTitle => 'Shifts';

  @override
  String get shiftSubtitle => 'Who works when. A booking can only be confirmed inside the doctor\'s shift.';

  @override
  String get shiftAddTitle => 'Add a shift';

  @override
  String get shiftClinician => 'Doctor or nurse';

  @override
  String get shiftDate => 'Date';

  @override
  String get shiftStart => 'Starts at';

  @override
  String get shiftLength => 'Length';

  @override
  String shiftHours(Object hours) {
    return '$hours h';
  }

  @override
  String get shiftAdd => 'Add shift';

  @override
  String get shiftAdded => 'Shift added.';

  @override
  String get shiftNoClinicians => 'No doctors or nurses have a clinical role at this hospital yet.';

  @override
  String get shiftEveryone => 'Everyone';

  @override
  String get shiftEmpty => 'No upcoming shifts.';

  @override
  String get shiftEmptyHint => 'Add a shift so booking requests in that time can be confirmed.';

  @override
  String get shiftOnShift => 'On shift';

  @override
  String get shiftShiftEnded => 'Shift ended';

  @override
  String shiftStartsIn(Object label) {
    return 'Starts in $label';
  }

  @override
  String get shiftRemove => 'Remove';

  @override
  String get shiftRemoveTitle => 'Remove this shift?';

  @override
  String get shiftRemoveBody => 'Bookings in this time can no longer be confirmed for this person.';

  @override
  String get shiftRemoved => 'Shift removed.';

  @override
  String get shiftInPast => 'Choose a start time in the future.';

  @override
  String get shiftPickClinician => 'Choose who works this shift.';

  @override
  String get shiftPreview => 'New shift';

  @override
  String get signUpCreateAccount => 'Create an account';

  @override
  String get signUpTitle => 'Finish signing up';

  @override
  String get signUpLead =>
      'Tell us a little about you and choose the hospital you visit. You can book there as soon as you finish.';

  @override
  String get signUpSignedInAs => 'Signed in as';

  @override
  String get signUpAboutTitle => 'About you';

  @override
  String get signUpGender => 'Gender';

  @override
  String get signUpFemale => 'Female';

  @override
  String get signUpMale => 'Male';

  @override
  String get signUpMaritalStatus => 'Marital status';

  @override
  String get signUpSingle => 'Single';

  @override
  String get signUpMarried => 'Married';

  @override
  String get signUpDateOfBirth => 'Date of birth';

  @override
  String get signUpDateOfBirthHint => 'It can be entered only once';

  @override
  String get signUpPhone => 'Mobile number';

  @override
  String get signUpPhoneHint => 'Optional, with the country code, for example +97333123456';

  @override
  String get signUpPhoneInvalid => 'Start with + and the country code, digits only.';

  @override
  String get signUpHomeTitle => 'Where you live';

  @override
  String get signUpNationality => 'Nationality';

  @override
  String get signUpResidenceCountry => 'Country you live in';

  @override
  String get signUpResidenceCity => 'City';

  @override
  String get signUpAddress => 'Address';

  @override
  String get signUpAddressInvalid => 'Enter your address.';

  @override
  String get signUpHospitalTitle => 'Your hospital';

  @override
  String get signUpHospitalLead => 'Hospitals in or serving your city come first.';

  @override
  String get signUpHospital => 'Hospital';

  @override
  String get signUpHospitalPlaceholder => 'Type to find a hospital';

  @override
  String get signUpChoose => 'Type to search';

  @override
  String get signUpRequired => 'Required';

  @override
  String get signUpSubmit => 'Finish signing up';

  @override
  String get signUpMissing => 'Fill in the highlighted fields first.';

  @override
  String get signUpDone => 'Welcome to CareTrack. Your account is ready.';

  @override
  String get signUpUseAnother => 'Use another account';

  @override
  String get signUpPatientNote =>
      'Every new account starts as a patient. Hospital staff get their access from an administrator.';

  @override
  String get staffRequestNav => 'Requests';

  @override
  String get staffRequestTitle => 'My requests';

  @override
  String get staffRequestSubtitle =>
      'Ask HR for a letter, a certificate, a correction or anything else that is not leave.';

  @override
  String get staffRequestNewRequest => 'New request';

  @override
  String get staffRequestType => 'What do you need?';

  @override
  String get staffRequestDetails => 'Details';

  @override
  String get staffRequestDetailsHint => 'For example who the letter is for, or what should be corrected.';

  @override
  String get staffRequestSend => 'Send to HR';

  @override
  String get staffRequestSent => 'Your request was sent to HR.';

  @override
  String get staffRequestEmpty => 'No requests yet.';

  @override
  String get staffRequestEmptyHint => 'Your requests to HR show up here.';

  @override
  String get staffRequestCancel => 'Cancel request';

  @override
  String get staffRequestCancelTitle => 'Cancel this request?';

  @override
  String get staffRequestCancelBody => 'HR will no longer see it as waiting.';

  @override
  String get staffRequestCancelled => 'Request cancelled.';

  @override
  String staffRequestRaised(Object when) {
    return 'Raised $when';
  }

  @override
  String staffRequestDecidedBy(Object name) {
    return 'By $name';
  }

  @override
  String get staffRequestNavHr => 'Staff requests';

  @override
  String get staffRequestHrTitle => 'Staff requests';

  @override
  String get staffRequestHrSubtitle =>
      'What the people at your hospitals ask HR for. Approve or reject what is waiting.';

  @override
  String get staffRequestHrEmpty => 'No staff requests here';

  @override
  String get staffRequestHrEmptyHint => 'Try another status.';

  @override
  String get staffRequestAll => 'All';

  @override
  String get staffRequestApprove => 'Approve';

  @override
  String get staffRequestReject => 'Reject';

  @override
  String staffRequestApproved(Object name) {
    return '$name\'s request approved.';
  }

  @override
  String staffRequestRejected(Object name) {
    return '$name\'s request rejected.';
  }

  @override
  String get staffRequestRejectTitle => 'Reject this request?';

  @override
  String staffRequestRejectMessage(Object name, Object type) {
    return '$name asked for: $type. Say why it is rejected.';
  }

  @override
  String get staffRequestRejectReason => 'Why';

  @override
  String get staffRequestTypesEmploymentLetter => 'Employment letter';

  @override
  String get staffRequestTypesSalaryCertificate => 'Salary certificate';

  @override
  String get staffRequestTypesDataCorrection => 'Data correction';

  @override
  String get staffRequestTypesGeneral => 'General HR request';

  @override
  String get staffNavQueue => 'Queue';

  @override
  String get staffNavDesk => 'Desk';

  @override
  String get staffNavShifts => 'Shifts';

  @override
  String get staffNavMore => 'More';

  @override
  String get staffQueueTitle => 'Booking queue';

  @override
  String get staffQueueSubtitle => 'Requests waiting for a decision, oldest first.';

  @override
  String get staffQueueEmpty => 'No requests are waiting.';

  @override
  String get staffQueueEmptyHint => 'New booking requests from patients show up here.';

  @override
  String get staffConfirm => 'Confirm';

  @override
  String get staffConfirmed => 'Request confirmed. The patient now has an appointment.';

  @override
  String get staffReject => 'Decline';

  @override
  String get staffRejectTitle => 'Decline this request?';

  @override
  String get staffRejectBody => 'The patient sees your reason and can book another time.';

  @override
  String get staffRejectReason => 'Reason for the patient';

  @override
  String get staffRejected => 'Request declined.';

  @override
  String staffWithClinician(Object clinician) {
    return 'with $clinician';
  }

  @override
  String get staffDeskTitle => 'Appointments desk';

  @override
  String get staffDeskSubtitle => 'Check patients in, and close visits that did not happen.';

  @override
  String get staffDeskEmpty => 'Nothing here right now.';

  @override
  String get staffDeskEmptyHint => 'Confirmed appointments show up here.';

  @override
  String get staffWaitingToArrive => 'Waiting to arrive';

  @override
  String get staffCheckedInTab => 'Checked in';

  @override
  String get staffCheckIn => 'Check in';

  @override
  String get staffCheckInTitle => 'How was the identity checked?';

  @override
  String get staffCheckedIn => 'Patient checked in.';

  @override
  String get staffNoShow => 'Did not arrive';

  @override
  String get staffNoShowTitle => 'Record that the patient did not arrive?';

  @override
  String get staffNoShowBody => 'The visit closes as missed and the patient sees your note.';

  @override
  String get staffNoShowReason => 'Note';

  @override
  String get staffNoShowDone => 'Recorded as missed.';

  @override
  String get staffNotSeen => 'Not seen';

  @override
  String get staffNotSeenTitle => 'Close this visit as not seen?';

  @override
  String get staffNotSeenBody => 'The patient was checked in but the consultation never started.';

  @override
  String get staffNotSeenReason => 'Reason';

  @override
  String get staffNotSeenDone => 'Visit closed as not seen.';

  @override
  String get staffVerificationIdCard => 'ID card';

  @override
  String get staffVerificationPassport => 'Passport';

  @override
  String get staffVerificationHospitalRecord => 'Hospital record';

  @override
  String get staffOverviewTitle => 'Staff';

  @override
  String get staffNoStaffHospital => 'You do not work at a hospital in CareTrack yet.';

  @override
  String get staffNoStaffHospitalHint => 'Ask your administrator to give you a role at your hospital.';

  @override
  String get staffLockedTitle => 'This screen is not open to you here.';

  @override
  String get staffLockedHint => 'Pick another hospital, or ask your administrator for access.';

  @override
  String takeoverAskedTitle(Object name) {
    return '$name asks you to take over this visit';
  }

  @override
  String get takeoverAskedHint => 'If you take over, you become responsible for the patient and get the room now.';

  @override
  String get takeoverAccept => 'Take over';

  @override
  String get takeoverDecline => 'Can\'t take over';

  @override
  String get takeoverAccepted => 'You are now responsible for this visit.';

  @override
  String get takeoverDeclined => 'Answered: you can\'t take over.';

  @override
  String takeoverWaitingTitle(Object name) {
    return 'Waiting for $name to answer';
  }

  @override
  String get takeoverWaitingHint => 'The responsible doctor does not change until they accept.';

  @override
  String get takeoverWithdraw => 'Withdraw request';

  @override
  String get takeoverWithdrawn => 'Request withdrawn.';

  @override
  String get takeoverInRoom => 'In the room';

  @override
  String get takeoverFree => 'At work and free: is asked first';

  @override
  String get takeoverAsk => 'Ask to take over';

  @override
  String takeoverAsked(Object name) {
    return '$name was asked to take over.';
  }

  @override
  String get teamNavTeam => 'Team';

  @override
  String get teamTeamTitle => 'My team';

  @override
  String get teamTeamSubtitle => 'The people who report to you, and the people who report to them.';

  @override
  String get teamTeamEmpty => 'No one reports to you';

  @override
  String get teamTeamEmptyHint =>
      'When you manage a department, or HR sets you as someone\'s manager, your team shows here.';

  @override
  String teamReports(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count reports', one: '1 report');
    return '$_temp0';
  }

  @override
  String get teamNavDepartment => 'Department';

  @override
  String get teamDepartmentTitle => 'My department';

  @override
  String get teamDepartmentSubtitle =>
      'Your colleagues in the departments you work in, and the departments under them.';

  @override
  String get teamDepartmentEmpty => 'Not linked to a department';

  @override
  String get teamDepartmentEmptyHint => 'HR links you to a position in a department; your colleagues then show here.';

  @override
  String teamPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count people', one: '1 person');
    return '$_temp0';
  }

  @override
  String get teamYou => 'You';

  @override
  String get teamMain => 'Main';

  @override
  String get teamNoOne => 'No one here yet.';

  @override
  String get testTitle => 'Tests';

  @override
  String get testOne => 'Test';

  @override
  String get testVisitNotStarted => 'You can order tests once the visit has started.';

  @override
  String get testNothingOrdered => 'No tests ordered yet';

  @override
  String get testKindsLaboratory => 'Laboratory';

  @override
  String get testKindsImaging => 'Imaging';

  @override
  String get testPrioritiesRoutine => 'Routine';

  @override
  String get testPrioritiesUrgent => 'Urgent';

  @override
  String get testOrder => 'Order tests';

  @override
  String get testPickTest => 'Test';

  @override
  String get testAddTest => 'Add a test';

  @override
  String get testAddAnother => 'Add another test';

  @override
  String testRemoveTest(Object number) {
    return 'Remove test $number';
  }

  @override
  String get testAlreadyOnList => 'This test is already on the list.';

  @override
  String get testQuestion => 'What do you want to know?';

  @override
  String get testQuestionHint => 'The laboratory or imaging reads this. For example: tired for a month, anaemia?';

  @override
  String get testCheckList => 'Check the list';

  @override
  String get testConfirmTitle => 'Check before you order';

  @override
  String get testConfirmHint => 'Tell the patient what to do before each test. They also see it under My results.';

  @override
  String get testNoPreparation => 'No preparation written for this test.';

  @override
  String get testChange => 'Change';

  @override
  String get testOrdered => 'Tests ordered.';

  @override
  String get testAlreadySaved => 'An earlier version of this was saved, this one was not. The latest is now shown.';

  @override
  String get testVisitNotReady => 'Tests can be ordered once the visit has started.';

  @override
  String testOrderedBy(Object name, Object time) {
    return 'Ordered by $name · $time';
  }

  @override
  String testQuestionLine(Object question) {
    return 'Question: $question';
  }

  @override
  String testPreparationLine(Object preparation) {
    return 'Before the test: $preparation';
  }

  @override
  String testClosedBy(Object reason) {
    return 'Reason: $reason';
  }

  @override
  String testClosedBy2(Object closedBy, Object reason) {
    return 'Reason ($closedBy): $reason';
  }

  @override
  String get testCancel => 'Cancel test';

  @override
  String testCancelTitle(Object test) {
    return 'Cancel $test?';
  }

  @override
  String get testCancelHint => 'It will not be done. This cannot be undone; you can order it again.';

  @override
  String get testReason => 'Reason';

  @override
  String get testCancelled => 'Test cancelled.';

  @override
  String get testRange => 'Range';

  @override
  String get testNoRange => 'No range';

  @override
  String testRangeBetween(Object low, Object high) {
    return '$low to $high';
  }

  @override
  String testRangeFrom(Object low) {
    return '$low or more';
  }

  @override
  String testRangeUpTo(Object high) {
    return '$high or less';
  }

  @override
  String get testFindings => 'Findings';

  @override
  String get testConclusion => 'Conclusion';

  @override
  String testSentBy(Object name, Object time) {
    return 'Sent by $name, $time';
  }

  @override
  String testCorrectedBecause(Object reason) {
    return 'Corrected: $reason';
  }

  @override
  String testReviewedBy(Object name, Object time) {
    return 'Reviewed by $name, $time';
  }

  @override
  String get testNoteForPatient => 'Note for the patient';

  @override
  String get testDoctorsNote => 'Doctor\'s note';

  @override
  String get testNoteHint => 'What it means and what comes next. The patient reads it with the result.';

  @override
  String get testUrgentResult => 'Urgent result';

  @override
  String get testShowEarlier => 'Show earlier versions';

  @override
  String get testHideEarlier => 'Hide earlier versions';

  @override
  String get testEarlierNote => 'Earlier version. A correction replaced it.';

  @override
  String get testReview => 'Review result';

  @override
  String get testCorrectedMeanwhile => 'This result was corrected meanwhile. Read the new one before you review it.';

  @override
  String get testNoteOutdated => 'This result was corrected after you started the note. Read it again.';

  @override
  String get testReadAgain => 'I have read it';

  @override
  String get testReviewDone => 'Mark as reviewed';

  @override
  String get testReviewed => 'Reviewed. The patient can now read the result.';

  @override
  String get testNothingToReviewHere => 'This result does not need a review any more.';

  @override
  String get testNavResults => 'Results';

  @override
  String get testToReviewTitle => 'Results to review';

  @override
  String get testToReviewSubtitle => 'Results of your patients that no doctor has reviewed yet, urgent first.';

  @override
  String get testNoResultsWaiting => 'No results waiting';

  @override
  String get testNoResultsWaitingHint => 'You are notified when a result arrives.';

  @override
  String testBorn(Object date) {
    return 'Born $date';
  }

  @override
  String get testBornUnknown => 'Date of birth not recorded';

  @override
  String get testMyTitle => 'My results';

  @override
  String get testMyOne => 'My test';

  @override
  String get testMySubtitle => 'Tests your doctors ordered, and the results they reviewed.';

  @override
  String get testNoTests => 'No tests yet';

  @override
  String get testNoTestsHint => 'Tests your doctor orders appear here.';

  @override
  String get testDoctor => 'Doctor';

  @override
  String get testHospital => 'Hospital';

  @override
  String get testOrderedOn => 'Ordered on';

  @override
  String get testPreparation => 'Before the test';

  @override
  String get testResult => 'Result';

  @override
  String get testPatientNoteResultedCorrecting => 'This result is being corrected. Your doctor will look at it again.';

  @override
  String get testPatientNoteResulted => 'Waiting for your doctor. You can read the result once they have reviewed it.';

  @override
  String get testPatientNoteOrdered => 'This test still has to be done. Bring your ID.';

  @override
  String get testPatientNoteStarted => 'This test is being done.';

  @override
  String get testPatientNoteStopped => 'This test could not be done. Ask your doctor what comes next.';

  @override
  String get testPatientNoteCancelled => 'Your doctor cancelled this test. You do not have to do it.';

  @override
  String visitPlacePlannedRoom(String room) {
    return '$room (planned)';
  }

  @override
  String get visitPlaceRoomToBeSet => 'Room to be set';

  @override
  String get visitPlaceClinicianTitlesDoctor => 'Dr.';

  @override
  String get visitPlaceClinicianTitlesNurse => 'Nurse';

  @override
  String get visitTitle => 'Visit';

  @override
  String get visitSection => 'Visit';

  @override
  String get visitPatientNotArrived => 'The patient has not been checked in.';

  @override
  String get visitNoRoom => 'You have no room planned today. Ask the scheduler to plan one.';

  @override
  String visitCheckIn(Object room) {
    return 'Check in to $room';
  }

  @override
  String visitCheckedIn(Object room) {
    return 'You are checked in to $room.';
  }

  @override
  String visitInRoom(Object room, Object until) {
    return 'You are in $room, planned until $until.';
  }

  @override
  String get visitCheckOut => 'Check out';

  @override
  String visitCheckedOut(Object room) {
    return 'You checked out of $room.';
  }

  @override
  String get visitStart => 'Start visit';

  @override
  String get visitNotStarted => 'This visit has not started yet.';

  @override
  String get visitStarted => 'Visit started.';

  @override
  String get visitDoctor => 'Doctor';

  @override
  String get visitStartedAt => 'Started';

  @override
  String get visitEndedAt => 'Ended';

  @override
  String get visitSummary => 'Summary';

  @override
  String get visitTreatments => 'Treatments';

  @override
  String get visitNoTreatments => 'No treatments recorded yet';

  @override
  String get visitAddTreatment => 'Add treatment';

  @override
  String get visitTreatmentAdded => 'Treatment added.';

  @override
  String get visitTreatmentAlreadySaved => 'This treatment was already saved. Check the list.';

  @override
  String get visitTreatmentType => 'Treatment';

  @override
  String get visitChooseTreatment => 'Choose a treatment';

  @override
  String get visitWhatWasDone => 'What was done';

  @override
  String get visitOutcome => 'Outcome';

  @override
  String visitOutcomeLine(Object outcome) {
    return 'Outcome: $outcome';
  }

  @override
  String visitTypeDetail(Object categories, Object minutes) {
    return '$categories · $minutes min';
  }

  @override
  String get visitHandOver => 'Hand over';

  @override
  String get visitHandOverTitle => 'Hand over this visit';

  @override
  String get visitHandOverHint =>
      'A doctor in the room gets the visit at once. A doctor who is free elsewhere is asked first, and you stay responsible until they accept.';

  @override
  String get visitNoCandidates =>
      'No other doctor of this patient\'s care team is in the room, or at work and free. An administrator can add a doctor to the care team.';

  @override
  String get visitCheckAgain => 'Check again';

  @override
  String get visitReason => 'Reason';

  @override
  String visitHandedOver(Object name) {
    return 'Visit handed over to $name.';
  }

  @override
  String get visitFinish => 'Finish visit';

  @override
  String get visitFinishTitle => 'Finish this visit';

  @override
  String get visitFinishHint =>
      'The patient can read this summary once the visit is finished. It cannot be changed afterwards.';

  @override
  String get visitFinished => 'Visit finished. The patient can now read the summary.';

  @override
  String get visitCategoriesConsultation => 'Consultation';

  @override
  String get visitCategoriesProcedure => 'Procedure';

  @override
  String get visitCategoriesImaging => 'Imaging';

  @override
  String get visitCategoriesLaboratory => 'Laboratory';

  @override
  String get visitCategoriesEmergency => 'Emergency';

  @override
  String get visitCategoriesTherapy => 'Therapy';

  @override
  String get attendanceStylesDayPresent => 'On time';

  @override
  String get attendanceStylesDayLate => 'Late';

  @override
  String get attendanceStylesDayAbsent => 'Absent';

  @override
  String get attendanceStylesDayOnLeave => 'On leave';

  @override
  String get attendanceStylesDayOffDay => 'Day off';

  @override
  String get attendanceStylesDayNotInYet => 'Not in yet';

  @override
  String get attendanceStylesDayNoSchedule => 'No hours set';

  @override
  String get controlStylesControlStylesSemiControlled => 'Semi-controlled';

  @override
  String get controlStylesControlStylesControlled => 'Controlled';

  @override
  String get fileStylesClosedQuarantined => 'Waiting for the file check';

  @override
  String get fileStylesClosedRejected => 'This file was removed because it may be harmful.';

  @override
  String get fileStylesClosedRevoked => 'No longer available';

  @override
  String get guardianStylesRelationshipLabelsFather => 'Father';

  @override
  String get guardianStylesRelationshipLabelsMother => 'Mother';

  @override
  String get guardianStylesRelationshipLabelsLegalGuardian => 'Legal guardian';

  @override
  String get guardianStylesFilterOption => 'Father';

  @override
  String get guardianStylesFilterOption2 => 'Mother';

  @override
  String get guardianStylesFilterOption3 => 'Legal guardian';

  @override
  String get guardianStylesStatusWaiting => 'Waiting for the hospital';

  @override
  String get guardianStylesStatusConfirmed => 'Confirmed';

  @override
  String get guardianStylesStatusRefused => 'Refused';

  @override
  String get guardianStylesStatusEnded => 'Ended';

  @override
  String get hospitalStylesOpeningOpen24Hours => 'Open 24 hours';

  @override
  String get hospitalStylesOpeningOpenNow => 'Open now';

  @override
  String get hospitalStylesOpeningClosingSoon => 'Closing soon';

  @override
  String get hospitalStylesOpeningClosedNow => 'Closed now';

  @override
  String get hospitalStylesTypePublic => 'Public';

  @override
  String get hospitalStylesTypePrivate => 'Private';

  @override
  String get identityStylesUserTypeLabelsPatient => 'Patient';

  @override
  String get identityStylesUserTypeLabelsDoctor => 'Doctor';

  @override
  String get identityStylesUserTypeLabelsNurse => 'Nurse';

  @override
  String get identityStylesUserTypeLabelsPharmacist => 'Pharmacist';

  @override
  String get identityStylesUserTypeLabelsAdministrator => 'Administrator';

  @override
  String get identityStylesUserTypeLabelsEmployee => 'Employee';

  @override
  String get identityStylesUserTypeLabelsAccountant => 'Accountant';

  @override
  String get licenceStylesLicenceStylesMissing => 'Missing';

  @override
  String get licenceStylesLicenceStylesExpired => 'Ended';

  @override
  String get licenceStylesLicenceStylesExpiresSoon => 'Ends soon';

  @override
  String get licenceStylesLicenceStylesValid => 'Valid';

  @override
  String get payrollStylesRunDraft => 'Draft';

  @override
  String get payrollStylesRunApproved => 'Approved';

  @override
  String get payrollStylesRunPaid => 'Paid';

  @override
  String get prescriptionStylesStatusIssued => 'Waiting';

  @override
  String get prescriptionStylesStatusPartiallyCollected => 'Partly collected';

  @override
  String get prescriptionStylesStatusCollected => 'Collected';

  @override
  String get prescriptionStylesStatusCancelled => 'Cancelled';

  @override
  String get statusStylesBookingRequested => 'Waiting';

  @override
  String get statusStylesBookingConfirmed => 'Confirmed';

  @override
  String get statusStylesBookingCancelled => 'Withdrawn';

  @override
  String get statusStylesBookingRejected => 'Declined';

  @override
  String get statusStylesBookingExpired => 'Expired';

  @override
  String get statusStylesStaffRequestRequested => 'Waiting';

  @override
  String get statusStylesStaffRequestApproved => 'Approved';

  @override
  String get statusStylesStaffRequestRejected => 'Rejected';

  @override
  String get statusStylesStaffRequestCancelled => 'Cancelled';

  @override
  String get statusStylesPrivacyRequestWaiting => 'Waiting';

  @override
  String get statusStylesPrivacyRequestAnswered => 'Answered';

  @override
  String get statusStylesPrivacyRequestWithdrawn => 'Withdrawn';

  @override
  String get statusStylesPrivacyOutcomeDone => 'Done';

  @override
  String get statusStylesPrivacyOutcomePartly => 'Partly done';

  @override
  String get statusStylesPrivacyOutcomeRefused => 'Refused';

  @override
  String get statusStylesLeaveRequested => 'Waiting';

  @override
  String get statusStylesLeaveApproved => 'Approved';

  @override
  String get statusStylesLeaveRejected => 'Rejected';

  @override
  String get statusStylesLeaveCancelled => 'Cancelled';

  @override
  String get statusStylesAppointmentScheduled => 'Scheduled';

  @override
  String get statusStylesAppointmentCancelled => 'Cancelled';

  @override
  String get statusStylesAppointmentCheckedIn => 'Checked in';

  @override
  String get statusStylesAppointmentNoShow => 'Missed';

  @override
  String get statusStylesAppointmentInProgress => 'In progress';

  @override
  String get statusStylesAppointmentCompleted => 'Completed';

  @override
  String get statusStylesAppointmentNotSeen => 'Not seen';

  @override
  String get testStylesUrgent => 'Urgent';

  @override
  String get testStylesComparisonBelow => 'Below the range';

  @override
  String get testStylesComparisonInside => 'Inside the range';

  @override
  String get testStylesComparisonAbove => 'Above the range';

  @override
  String get testStylesComparisonNotCompared => 'Not compared';

  @override
  String get testStylesStaffOrdered => 'Ordered';

  @override
  String get testStylesStaffStarted => 'Started';

  @override
  String get testStylesStaffResulted => 'Result sent';

  @override
  String get testStylesStaffStopped => 'Stopped';

  @override
  String get testStylesStaffCancelled => 'Cancelled';

  @override
  String get testStylesWaiting => 'Waiting for your doctor';

  @override
  String get testStylesPatientOrdered => 'To be done';

  @override
  String get testStylesPatientStarted => 'Being done';

  @override
  String get testStylesPatientStopped => 'Not done';

  @override
  String get testStylesPatientCancelled => 'Cancelled';

  @override
  String get testStylesForStaffWaitingForReview => 'To review';

  @override
  String get testStylesForStaffCorrecting => 'Corrected, to review';

  @override
  String get testStylesForStaffReviewed => 'Reviewed';

  @override
  String get testStylesForPatientCorrecting => 'Being corrected';

  @override
  String get testStylesForPatientReviewed => 'Result ready';

  @override
  String get visitStylesHistoryActive => 'Active';

  @override
  String get visitStylesHistoryResolved => 'Resolved';

  @override
  String get visitStylesHistoryUnknown => 'Not known';

  @override
  String get shiftRulesShiftQuickStart => 'Morning';

  @override
  String get shiftRulesShiftQuickStart2 => 'Day';

  @override
  String get shiftRulesShiftQuickStart3 => 'Evening';

  @override
  String get shiftRulesShiftQuickStart4 => 'Night';

  @override
  String get appTagline => 'Your care, one calm timeline.';

  @override
  String get notificationSentencesBookingConfirmed => 'Your booking is confirmed';

  @override
  String get notificationSentencesBookingRejected => 'Your booking request was declined';

  @override
  String get notificationSentencesAppointmentCancelled => 'An appointment was cancelled';

  @override
  String get notificationSentencesVisitCancelled => 'The hospital cancelled your visit';

  @override
  String get notificationSentencesVisitCancelledAsAsked => 'Your visit was cancelled as you asked';

  @override
  String get notificationSentencesPrescriptionReady => 'You have a new prescription';

  @override
  String get notificationSentencesPrescriptionCancelled => 'A prescription was cancelled';

  @override
  String get notificationSentencesPaymentRecorded => 'Your payment was recorded';

  @override
  String get notificationSentencesRefundRecorded => 'Your refund was recorded';

  @override
  String get notificationSentencesLeaveApproved => 'Your leave request was approved';

  @override
  String get notificationSentencesLeaveRejected => 'Your leave request was declined';

  @override
  String get notificationSentencesStaffRequestApproved => 'Your request to HR was approved';

  @override
  String get notificationSentencesStaffRequestRejected => 'Your request to HR was declined';

  @override
  String get notificationSentencesPayslipApproved => 'Your payslip is approved';

  @override
  String get notificationSentencesChatMessage => 'You have a new message';

  @override
  String get notificationSentencesTestResultSent => 'A test result is ready to review';

  @override
  String get notificationSentencesTestResultUrgent => 'An urgent test result is ready';

  @override
  String get notificationSentencesTestStopped => 'A test could not be done';

  @override
  String get notificationSentencesTestResultReviewed => 'A test result is ready';

  @override
  String get notificationSentencesTakeoverAsked => 'You are asked to take over a visit';

  @override
  String get notificationSentencesTakeoverAccepted => 'A colleague took over the visit';

  @override
  String get notificationSentencesTakeoverDeclined => 'A colleague can\'t take over the visit';

  @override
  String get notificationSentencesPrivacyRequestReceived => 'A privacy request is waiting';

  @override
  String get notificationSentencesPrivacyRequestDue => 'A privacy request is due soon';

  @override
  String get notificationSentencesPrivacyRequestAnswered => 'Your privacy request was answered';

  @override
  String get notificationSentencesGuardianshipAsked => 'Somebody asks to look after a child';

  @override
  String get notificationSentencesGuardianshipDecided => 'Your request for a child was answered';

  @override
  String get notificationSentencesGuardianshipEnded => 'Your access to a child\'s care has ended';

  @override
  String get notificationSentencesChildGrowsUp => 'A child you look after will soon manage their own care';

  @override
  String get notificationSentencesLicenceExpiresSoon => 'Your licence ends soon';

  @override
  String get notificationSentencesLicenceExpired => 'Your licence has ended';

  @override
  String get notificationSentencesStaffLicenceExpiresSoon => 'A staff licence ends soon';

  @override
  String get notificationSentencesStaffLicenceExpired => 'A staff licence has ended';

  @override
  String get serverErrorAbsenceSessionNotFound => 'Absence session not found.';

  @override
  String get serverErrorAccessDenied => 'Access denied.';

  @override
  String get serverErrorAccountingAlreadySetUp => 'The books of this organization are already set up.';

  @override
  String get serverErrorAccountingNotSetUp => 'Set up the books of this organization first.';

  @override
  String get serverErrorAccountHasChildren => 'Account has sub-accounts.';

  @override
  String get serverErrorAccountHasTransactions => 'Account has journal lines; archive it instead.';

  @override
  String get serverErrorAccountInvalidParent => 'Parent must be a group account of the same type, without cycles.';

  @override
  String get serverErrorAccountMappingInvalid => 'Mapping needs an active leaf account of the matching type.';

  @override
  String get serverErrorAccountMappingMissing => 'Map every account the automatic postings use first.';

  @override
  String get serverErrorAccountNotFound => 'Account not found.';

  @override
  String get serverErrorAccountNotPostable => 'Journal lines can only use active leaf accounts.';

  @override
  String get serverErrorAccountNumberTaken => 'Account number already used.';

  @override
  String get serverErrorAccountSystemProtected => 'System or mapped accounts cannot be deleted or archived.';

  @override
  String get serverErrorAppointmentNotFound => 'Appointment not found.';

  @override
  String get serverErrorArabicNameExists => 'Another entry has this Arabic name.';

  @override
  String get serverErrorArabicNameInvalid => 'Write the name with Arabic letters, up to 200 characters.';

  @override
  String get serverErrorArabicNameTargetNotFound => 'This entry was not found.';

  @override
  String get serverErrorAssignmentCodeExists => 'Assignment code exists.';

  @override
  String get serverErrorAssignmentDepartmentInvalid => 'Assignment department invalid.';

  @override
  String get serverErrorAssignmentHospitalInvalid => 'Assignment hospital invalid.';

  @override
  String get serverErrorAssignmentIntervalInvalid => 'Assignment interval invalid.';

  @override
  String get serverErrorAssignmentNotFound => 'Assignment not found.';

  @override
  String get serverErrorAssignmentOutsideEmployment => 'Assignment outside employment.';

  @override
  String get serverErrorAssignmentOverlap => 'Assignment overlap.';

  @override
  String get serverErrorAssignmentPositionInvalidOrCredentialRequired =>
      'Assignment position invalid or credential required.';

  @override
  String get serverErrorAssignmentStillActive => 'Only an ended assignment can be linked again.';

  @override
  String get serverErrorAttendanceDateInvalid => 'Choose a day up to today, within the last year.';

  @override
  String get serverErrorAuthenticationRequired => 'Authentication required.';

  @override
  String get serverErrorBookingNotFound => 'Booking not found.';

  @override
  String get serverErrorCareTeamExists => 'Clinician already assigned to patient.';

  @override
  String get serverErrorCareTeamNotFound => 'Assignment not found.';

  @override
  String get serverErrorChargeNotFound => 'Charge not found.';

  @override
  String get serverErrorChargeNotPayable => 'This charge has nothing left to pay.';

  @override
  String get serverErrorChatCrossHospital =>
      'Chat never crosses Hospitals: this person does not belong to this Hospital.';

  @override
  String get serverErrorChatIdempotencyConflict => 'This message key was already used for a different message.';

  @override
  String get serverErrorChatMessageEmpty => 'A message needs text or an attachment.';

  @override
  String get serverErrorChatMessageNotFound => 'Message not found.';

  @override
  String get serverErrorChatNotFound => 'Conversation not found.';

  @override
  String get serverErrorChatNotSender => 'Only the sender may change this message.';

  @override
  String get serverErrorChatPartnerNotAllowed => 'You cannot start a conversation with this person.';

  @override
  String get serverErrorChatReactionInvalid => 'This reaction is not offered.';

  @override
  String get serverErrorChatSupportUnavailable => 'Patient support is not available at this Hospital.';

  @override
  String get serverErrorCityCodeExists => 'City code already exists.';

  @override
  String get serverErrorCityNotFound => 'City not found.';

  @override
  String get serverErrorClosureExists => 'This hospital is already closed on that day.';

  @override
  String get serverErrorClosureInvalid =>
      'A closure is today or later, and its referral is another active hospital of the organization.';

  @override
  String get serverErrorClosureNotFound => 'Closure not found.';

  @override
  String get serverErrorCompanyInactive => 'Company inactive.';

  @override
  String get serverErrorCompanyNotFound => 'Company not found.';

  @override
  String get serverErrorConfirmedBookingWithoutAppointment => 'Confirmed booking has no appointment.';

  @override
  String get serverErrorCountryCodeExists => 'Country code already exists.';

  @override
  String get serverErrorCountryInactive => 'Country is not active.';

  @override
  String get serverErrorCountryNotFound => 'Country not found.';

  @override
  String get serverErrorCountryProviderInvalid =>
      'The country provider sent data CareTrack cannot use; nothing was changed.';

  @override
  String get serverErrorCountryProviderUnavailable =>
      'The country provider is not configured or not reachable; nothing was changed.';

  @override
  String get serverErrorCoverageCityExists => 'City already covered.';

  @override
  String get serverErrorCoverageCityNotFound => 'Covered city not found.';

  @override
  String get serverErrorCoverageCountryMismatch => 'Covered city must be in the hospital country.';

  @override
  String get serverErrorCoverageIntervalInvalid => 'Coverage must fit a future part of the clinician shift.';

  @override
  String get serverErrorCoverageNotFound => 'Coverage not found.';

  @override
  String get serverErrorCoverageOverlap => 'Room or clinician is already covered in this interval.';

  @override
  String get serverErrorCprExists => 'User identifier already exists.';

  @override
  String get serverErrorCprInvalid => 'Invalid CPR format.';

  @override
  String get serverErrorDataConflict => 'The requested change conflicts with existing data.';

  @override
  String get serverErrorDepartmentCodeExists => 'Department code exists.';

  @override
  String get serverErrorDepartmentNotFound => 'Department not found.';

  @override
  String get serverErrorDepartmentParentInvalid => 'Parent must be an active department in this Hospital.';

  @override
  String get serverErrorDispenseNotFound => 'Dispense not found.';

  @override
  String get serverErrorEmployeeNotAssigned => 'Link the person to a position at this Hospital first.';

  @override
  String get serverErrorEmployeeTypeInvalid => 'Patients are not linked to positions.';

  @override
  String get serverErrorEmploymentCodeExists => 'Employment code exists.';

  @override
  String get serverErrorEmploymentDatesInvalid => 'Employment dates invalid.';

  @override
  String get serverErrorEmploymentInactive => 'Employment inactive.';

  @override
  String get serverErrorEmploymentNotFound => 'Employment not found.';

  @override
  String get serverErrorEmploymentOverlap => 'Employment overlap.';

  @override
  String get serverErrorEnrollmentExists => 'You are already registered as a patient at this hospital.';

  @override
  String get serverErrorFamilyHistoryInvalid => 'Invalid family history entry.';

  @override
  String get serverErrorFilterInvalid => 'Invalid search.';

  @override
  String get serverErrorFiscalLaterPeriodClosed => 'A later period is closed; reopen it first.';

  @override
  String get serverErrorFiscalPeriodClosed => 'The fiscal period for this date is closed.';

  @override
  String get serverErrorFiscalPeriodHasDrafts => 'Post or delete the draft entries of this period first.';

  @override
  String get serverErrorFiscalPeriodLocked => 'The fiscal period is locked.';

  @override
  String get serverErrorFiscalPeriodMissing => 'No fiscal period covers this date.';

  @override
  String get serverErrorFiscalPeriodNotFound => 'Fiscal period not found.';

  @override
  String get serverErrorFiscalPreviousPeriodOpen => 'Close the earlier periods first.';

  @override
  String get serverErrorFiscalStateInvalid => 'This fiscal status change is not allowed.';

  @override
  String get serverErrorFiscalYearInvalid =>
      'A fiscal year runs from the first day of a month for 1 to 12 whole months.';

  @override
  String get serverErrorFiscalYearNotFound => 'Fiscal year not found.';

  @override
  String get serverErrorFiscalYearOverlap => 'Fiscal years cannot overlap.';

  @override
  String get serverErrorHospitalCodeExists => 'Hospital code already exists.';

  @override
  String get serverErrorHospitalCountryRequired => 'Hospital country required.';

  @override
  String get serverErrorHospitalLocationMismatch => 'Hospital location must match selected country and city.';

  @override
  String get serverErrorIdentitySubjectExists => 'User identifier already exists.';

  @override
  String get serverErrorInternalError => 'Something went wrong.';

  @override
  String get serverErrorJournalAlreadyReversed => 'Journal entry already reversed.';

  @override
  String get serverErrorJournalEntryNotEditable => 'Only manual drafts can be changed.';

  @override
  String get serverErrorJournalEntryNotFound => 'Journal entry not found.';

  @override
  String get serverErrorJournalLineInvalid =>
      'An entry needs at least two lines, each with an amount on exactly one side.';

  @override
  String get serverErrorJournalReversalNotAllowed => 'Only posted manual entries can be reversed.';

  @override
  String get serverErrorJournalSelfPost => 'Another accountant must post an entry above the self-post limit.';

  @override
  String get serverErrorJournalUnbalanced => 'Debits and credits must be equal and not zero.';

  @override
  String get serverErrorLastAdminRequired => 'Cannot remove the last active platform administrator.';

  @override
  String get serverErrorLeaveNoteRequired => 'Say why the request is rejected.';

  @override
  String get serverErrorLeaveNotFound => 'Leave request not found.';

  @override
  String get serverErrorLeaveTypeNameTaken => 'Another leave type has this name.';

  @override
  String get serverErrorLeaveTypeNotFound => 'Leave type not found.';

  @override
  String get serverErrorManagerInvalid => 'The manager must work in this department or a department above it.';

  @override
  String get serverErrorManagerLoop => 'This would make someone their own manager.';

  @override
  String get serverErrorManagerNotAssigned => 'The manager must be linked to a position at this Hospital.';

  @override
  String get serverErrorManagerSelf => 'A person cannot be their own manager.';

  @override
  String get serverErrorMediaReadFailed => 'File could not be read.';

  @override
  String get serverErrorMediaStoreFailed => 'File could not be stored.';

  @override
  String get serverErrorMediaTypeUnsupported => 'Unsupported media type.';

  @override
  String get serverErrorMedicalHistoryInvalid => 'Invalid medical history entry.';

  @override
  String get serverErrorMedicineCountryScopeInvalid => 'Medicine country scope invalid.';

  @override
  String get serverErrorMedicineNotFound => 'Medicine not found.';

  @override
  String get serverErrorMethodNotAllowed => 'Method not allowed.';

  @override
  String get serverErrorNationalityCountryInvalid => 'Invalid nationality country.';

  @override
  String get serverErrorNotificationNotFound => 'Notification not found.';

  @override
  String get serverErrorNotificationPreferencesInvalid => 'List each notification type once.';

  @override
  String get serverErrorNotificationQuietHoursInvalid => 'Quiet hours need a start and a different end.';

  @override
  String get serverErrorNotAcceptable => 'Response type not acceptable.';

  @override
  String get serverErrorOpeningHoursInvalid => 'Opening periods cannot overlap or be empty.';

  @override
  String get serverErrorOrganizationNotFound => 'Organization not found.';

  @override
  String get serverErrorPageInvalid => 'Page must be nonnegative and size between 1 and 100.';

  @override
  String get serverErrorPatientEnrollmentRequired => 'Patient role requires an active Hospital enrollment.';

  @override
  String get serverErrorPatientHospitalInvalid => 'Hospital enrollment is for patients.';

  @override
  String get serverErrorPatientHospitalRequired => 'Patient hospital is required.';

  @override
  String get serverErrorPatientNotFound => 'Patient not found in hospital.';

  @override
  String get serverErrorPatientTimeTaken =>
      'You already have a visit or a shift at that time, at this or another hospital.';

  @override
  String get serverErrorPaymentExceedsOutstanding => 'Payment is more than the charge still owes.';

  @override
  String get serverErrorPaymentNotFound => 'Payment not found.';

  @override
  String get serverErrorPayrollAdjustmentInvalid => 'An adjustment needs a label and an amount other than zero.';

  @override
  String get serverErrorPayrollPeriodInvalid => 'Choose this month or a past one.';

  @override
  String get serverErrorPayrollRunExists => 'This hospital already has a payroll run for that month.';

  @override
  String get serverErrorPayrollRunNotFound => 'Payroll run not found.';

  @override
  String get serverErrorPayrollStateInvalid => 'This payroll run can no longer be changed this way.';

  @override
  String get serverErrorPayslipNotFound => 'Payslip not found.';

  @override
  String get serverErrorPharmacyNotFound => 'Pharmacy not found.';

  @override
  String get serverErrorPickupNotFound => 'Pickup not found.';

  @override
  String get serverErrorPositionCodeExists => 'Position code exists.';

  @override
  String get serverErrorPositionNotFound => 'Position not found.';

  @override
  String get serverErrorPrescriptionItemNotFound => 'Prescription item not found.';

  @override
  String get serverErrorPrescriptionNotFound => 'Prescription not found.';

  @override
  String get serverErrorPriceInvalid =>
      'A medicine price names an active medicine of this hospital; a consultation price names none.';

  @override
  String get serverErrorPrivacyRequestNotFound => 'Privacy request not found.';

  @override
  String get serverErrorPrivacyRequestOwn => 'A colleague has to answer your own request.';

  @override
  String get serverErrorReasonRequired => 'Cancellation reason required.';

  @override
  String get serverErrorReceiptNotFound => 'Receipt not found.';

  @override
  String get serverErrorRefundExceedsPayment => 'Refund is more than the payment has left to refund.';

  @override
  String get serverErrorReportRangeInvalid => 'Choose a date range of at most 24 months.';

  @override
  String get serverErrorRequestInvalid => 'Request parameters or body are invalid.';

  @override
  String get serverErrorResidenceCountryInvalid => 'Invalid residence country.';

  @override
  String get serverErrorRoleAlreadyGranted => 'Role is already assigned at this scope.';

  @override
  String get serverErrorRoleGrantFromPosition => 'This role came with a position; unlink the position instead.';

  @override
  String get serverErrorRoleGrantNotFound => 'Role grant not found.';

  @override
  String get serverErrorRoleNotAssignable => 'The patient and administrator roles cannot come with a position.';

  @override
  String get serverErrorRoleNotFound => 'Role not found.';

  @override
  String get serverErrorRoleScopeInvalid => 'Platform admin requires an administrator and Organization scope.';

  @override
  String get serverErrorRoomCodeExists => 'Room code already exists.';

  @override
  String get serverErrorRoomNotFound => 'Room not found.';

  @override
  String get serverErrorRouteNotFound => 'Route not found.';

  @override
  String get serverErrorSalaryEmployeeInvalid => 'Salaries are for people employed and placed at your hospitals.';

  @override
  String get serverErrorSickNoteDatesInvalid =>
      'A sick leave needs a first and last day of rest, from the visit day, at most 30 days.';

  @override
  String get serverErrorSortUnsupported => 'Unsupported sort.';

  @override
  String get serverErrorStaffRequestNotFound => 'Staff request not found.';

  @override
  String get serverErrorStockLotNotFound => 'Stock lot not found.';

  @override
  String get serverErrorSuccessorInvalid => 'Incoming clinician must differ from current clinician.';

  @override
  String get serverErrorSupplierNotFound => 'Supplier not found.';

  @override
  String get serverErrorTemplateNotFound => 'Template not found.';

  @override
  String get serverErrorTemplateReadOnly => 'Ready-made templates cannot be changed; copy it first.';

  @override
  String get serverErrorTimeZoneInvalid => 'Invalid time zone.';

  @override
  String get serverErrorTreatmentTypeNotFound => 'Treatment type not found in hospital.';

  @override
  String get serverErrorUserNotActive => 'User account must be active.';

  @override
  String get serverErrorUserNotFound => 'User not found.';

  @override
  String get serverErrorValidationFailed => 'Request validation failed.';

  @override
  String get serverErrorWorkScheduleInvalid => 'The working day must end after it starts.';

  @override
  String get serverErrorWrittenDocumentNeedsVisit => 'Documents can be written once the patient has arrived.';

  @override
  String get serverErrorWrittenDocumentNotAllowed => 'Only the visit\'s clinician can write this document.';

  @override
  String get serverErrorWrittenDocumentNotFound => 'Document not found.';
}
