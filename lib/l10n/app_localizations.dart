import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  /// No description provided for @identityFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get identityFirstName;

  /// No description provided for @identityMiddleName.
  ///
  /// In en, this message translates to:
  /// **'Middle name'**
  String get identityMiddleName;

  /// No description provided for @identityFamilyName.
  ///
  /// In en, this message translates to:
  /// **'Family name'**
  String get identityFamilyName;

  /// No description provided for @identityNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your names as on your ID card.'**
  String get identityNameHint;

  /// No description provided for @identityAskQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did a hospital give you a code?'**
  String get identityAskQuestion;

  /// No description provided for @identityAskHint.
  ///
  /// In en, this message translates to:
  /// **'It is on the paper that Reception printed for you. It opens the record that the hospital already has.'**
  String get identityAskHint;

  /// No description provided for @identityHaveCode.
  ///
  /// In en, this message translates to:
  /// **'I have a code'**
  String get identityHaveCode;

  /// No description provided for @identityNoCode.
  ///
  /// In en, this message translates to:
  /// **'I have no code'**
  String get identityNoCode;

  /// No description provided for @identityCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get identityCode;

  /// No description provided for @identityCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Ten letters and digits'**
  String get identityCodeHint;

  /// No description provided for @identityBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get identityBirthDate;

  /// No description provided for @identityOpen.
  ///
  /// In en, this message translates to:
  /// **'Open my record'**
  String get identityOpen;

  /// No description provided for @identityOpened.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CareTrack. Your record is open.'**
  String get identityOpened;

  /// No description provided for @identityWantsBoth.
  ///
  /// In en, this message translates to:
  /// **'Enter the code and your birth date.'**
  String get identityWantsBoth;

  /// No description provided for @identityNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get identityNameTitle;

  /// No description provided for @identityNameSave.
  ///
  /// In en, this message translates to:
  /// **'Save name'**
  String get identityNameSave;

  /// No description provided for @identityNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Name saved.'**
  String get identityNameSaved;

  /// No description provided for @identityNameLocked.
  ///
  /// In en, this message translates to:
  /// **'Checked with your ID card. Ask Reception to change it.'**
  String get identityNameLocked;

  /// No description provided for @identityBringCard.
  ///
  /// In en, this message translates to:
  /// **'Bring your ID card to your next visit.'**
  String get identityBringCard;

  /// No description provided for @identityCardChecked.
  ///
  /// In en, this message translates to:
  /// **'ID card checked'**
  String get identityCardChecked;

  /// No description provided for @identityCprEnd.
  ///
  /// In en, this message translates to:
  /// **'CPR ends in {digits}'**
  String identityCprEnd(String digits);

  /// No description provided for @notificationTypeLabelsHospitalJoined.
  ///
  /// In en, this message translates to:
  /// **'Registered at a hospital'**
  String get notificationTypeLabelsHospitalJoined;

  /// No description provided for @notificationSentencesHospitalJoined.
  ///
  /// In en, this message translates to:
  /// **'You are now registered at a hospital'**
  String get notificationSentencesHospitalJoined;

  /// No description provided for @serverErrorNameChecked.
  ///
  /// In en, this message translates to:
  /// **'Ask the hospital to change this name.'**
  String get serverErrorNameChecked;

  /// No description provided for @serverErrorSignInCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'This code doesn\'t work. Check it and your birth date, or ask Reception for a new one.'**
  String get serverErrorSignInCodeInvalid;

  /// No description provided for @notificationTypeLabelsVisitReminder.
  ///
  /// In en, this message translates to:
  /// **'Visit reminder'**
  String get notificationTypeLabelsVisitReminder;

  /// No description provided for @notificationSentencesVisitReminder.
  ///
  /// In en, this message translates to:
  /// **'You have a visit coming up'**
  String get notificationSentencesVisitReminder;

  /// No description provided for @reminderChannel.
  ///
  /// In en, this message translates to:
  /// **'Visit reminders'**
  String get reminderChannel;

  /// No description provided for @reminderQuietChannel.
  ///
  /// In en, this message translates to:
  /// **'Visit reminders in quiet hours'**
  String get reminderQuietChannel;

  /// No description provided for @reminderAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit reminder'**
  String get reminderAlertTitle;

  /// No description provided for @moveMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get moveMove;

  /// No description provided for @moveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move this visit'**
  String get moveTitle;

  /// No description provided for @moveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose another time with the same doctor. The hospital then confirms it.'**
  String get moveSubtitle;

  /// No description provided for @moveNow.
  ///
  /// In en, this message translates to:
  /// **'Your visit now'**
  String get moveNow;

  /// No description provided for @moveNewTime.
  ///
  /// In en, this message translates to:
  /// **'New time'**
  String get moveNewTime;

  /// No description provided for @moveChooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose a time above'**
  String get moveChooseTime;

  /// No description provided for @moveStays.
  ///
  /// In en, this message translates to:
  /// **'Your visit on {time} stays until the hospital confirms the new time.'**
  String moveStays(String time);

  /// No description provided for @moveSend.
  ///
  /// In en, this message translates to:
  /// **'Ask to move'**
  String get moveSend;

  /// No description provided for @moveSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent. Your visit stays until the hospital confirms the new time.'**
  String get moveSent;

  /// No description provided for @moveNotMovable.
  ///
  /// In en, this message translates to:
  /// **'This visit can\'t be moved'**
  String get moveNotMovable;

  /// No description provided for @moveNotMovableHint.
  ///
  /// In en, this message translates to:
  /// **'It has changed, or the time to cancel or move it has passed.'**
  String get moveNotMovableHint;

  /// No description provided for @moveKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep the old time'**
  String get moveKeep;

  /// No description provided for @moveAsked.
  ///
  /// In en, this message translates to:
  /// **'You asked to move this to {time}'**
  String moveAsked(String time);

  /// No description provided for @moveWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get moveWithdraw;

  /// No description provided for @moveWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this request?'**
  String get moveWithdrawTitle;

  /// No description provided for @moveWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'Your visit stays at the old time.'**
  String get moveWithdrawBody;

  /// No description provided for @moveCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Your request for another time ends too. Tell the hospital why, so they can offer the time to someone else.'**
  String get moveCancelBody;

  /// No description provided for @moveMovedTo.
  ///
  /// In en, this message translates to:
  /// **'Moved to {time}'**
  String moveMovedTo(String time);

  /// No description provided for @moveFrom.
  ///
  /// In en, this message translates to:
  /// **'Instead of {time}'**
  String moveFrom(String time);

  /// No description provided for @moveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Move this visit?'**
  String get moveConfirmTitle;

  /// No description provided for @moveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The visit on {time} is then free.'**
  String moveConfirmBody(String time);

  /// No description provided for @moveConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Visit moved. The patient is told.'**
  String get moveConfirmed;

  /// No description provided for @moveRejectBody.
  ///
  /// In en, this message translates to:
  /// **'The visit stays as it is. The patient sees your reason.'**
  String get moveRejectBody;

  /// No description provided for @notificationSentencesVisitMoved.
  ///
  /// In en, this message translates to:
  /// **'Your visit was moved'**
  String get notificationSentencesVisitMoved;

  /// No description provided for @notificationTypeLabelsVisitMoved.
  ///
  /// In en, this message translates to:
  /// **'Visit moved'**
  String get notificationTypeLabelsVisitMoved;

  /// No description provided for @notificationSentencesVisitNotMoved.
  ///
  /// In en, this message translates to:
  /// **'Your visit stays at the old time'**
  String get notificationSentencesVisitNotMoved;

  /// No description provided for @notificationTypeLabelsVisitNotMoved.
  ///
  /// In en, this message translates to:
  /// **'Visit not moved'**
  String get notificationTypeLabelsVisitNotMoved;

  /// No description provided for @notificationSentencesAppointmentMoved.
  ///
  /// In en, this message translates to:
  /// **'A visit was moved'**
  String get notificationSentencesAppointmentMoved;

  /// No description provided for @notificationTypeLabelsAppointmentMoved.
  ///
  /// In en, this message translates to:
  /// **'A patient\'s visit moved'**
  String get notificationTypeLabelsAppointmentMoved;

  /// No description provided for @commonErrorCodesMoveAlreadyRequested.
  ///
  /// In en, this message translates to:
  /// **'You already asked to move this visit.'**
  String get commonErrorCodesMoveAlreadyRequested;

  /// No description provided for @commonErrorCodesSameTime.
  ///
  /// In en, this message translates to:
  /// **'The visit is already at this time. Choose another.'**
  String get commonErrorCodesSameTime;

  /// No description provided for @reminderHospitalTime.
  ///
  /// In en, this message translates to:
  /// **'{time} (hospital time)'**
  String reminderHospitalTime(String time);

  /// No description provided for @reminderTwoDays.
  ///
  /// In en, this message translates to:
  /// **'You have a visit in two days, at {time}. You can still move or cancel it.'**
  String reminderTwoDays(String time);

  /// No description provided for @reminderTomorrow.
  ///
  /// In en, this message translates to:
  /// **'You have a visit tomorrow at {time}.'**
  String reminderTomorrow(String time);

  /// No description provided for @reminderChildTwoDays.
  ///
  /// In en, this message translates to:
  /// **'A child you look after has a visit in two days, at {time}. You can still move or cancel it.'**
  String reminderChildTwoDays(String time);

  /// No description provided for @reminderChildTomorrow.
  ///
  /// In en, this message translates to:
  /// **'A child you look after has a visit tomorrow at {time}.'**
  String reminderChildTomorrow(String time);

  /// No description provided for @reminderOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Shall we remind you of your visits?'**
  String get reminderOfferTitle;

  /// No description provided for @reminderOfferMessage.
  ///
  /// In en, this message translates to:
  /// **'Your phone can remind you two evenings before a visit and the evening before, also when CareTrack is closed. It shows only the time, without names or the hospital. Your phone will ask you to allow it.'**
  String get reminderOfferMessage;

  /// No description provided for @reminderOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderOfferAccept;

  /// No description provided for @reminderOfferDecline.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get reminderOfferDecline;

  /// No description provided for @reminderStatusOn.
  ///
  /// In en, this message translates to:
  /// **'This phone shows visit reminders'**
  String get reminderStatusOn;

  /// No description provided for @reminderStatusOff.
  ///
  /// In en, this message translates to:
  /// **'This phone does not show visit reminders'**
  String get reminderStatusOff;

  /// No description provided for @reminderTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get reminderTurnOn;

  /// No description provided for @paymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get paymentTitle;

  /// No description provided for @paymentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What is still to pay, and your receipts.'**
  String get paymentSubtitle;

  /// No description provided for @paymentToPay.
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get paymentToPay;

  /// No description provided for @paymentWhere.
  ///
  /// In en, this message translates to:
  /// **'Pay at the desk of the hospital.'**
  String get paymentWhere;

  /// No description provided for @paymentNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to pay'**
  String get paymentNothing;

  /// No description provided for @paymentReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get paymentReceipts;

  /// No description provided for @paymentNoReceipts.
  ///
  /// In en, this message translates to:
  /// **'No receipts yet'**
  String get paymentNoReceipts;

  /// No description provided for @paymentNoReceiptsHint.
  ///
  /// In en, this message translates to:
  /// **'Receipts appear here after you pay at a hospital.'**
  String get paymentNoReceiptsHint;

  /// No description provided for @paymentReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get paymentReceipt;

  /// No description provided for @paymentPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get paymentPatient;

  /// No description provided for @paymentDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get paymentDate;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paymentMethod;

  /// No description provided for @paymentReference.
  ///
  /// In en, this message translates to:
  /// **'Slip number'**
  String get paymentReference;

  /// No description provided for @paymentTakenBy.
  ///
  /// In en, this message translates to:
  /// **'Taken by'**
  String get paymentTakenBy;

  /// No description provided for @paymentTotal.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get paymentTotal;

  /// No description provided for @paymentGivenBack.
  ///
  /// In en, this message translates to:
  /// **'Given back'**
  String get paymentGivenBack;

  /// No description provided for @paymentStillOpen.
  ///
  /// In en, this message translates to:
  /// **'Still to pay today'**
  String get paymentStillOpen;

  /// No description provided for @paymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get paymentCancelled;

  /// No description provided for @paymentCancelledNote.
  ///
  /// In en, this message translates to:
  /// **'This receipt was entered by mistake and doesn\'t count.'**
  String get paymentCancelledNote;

  /// No description provided for @paymentRefunded.
  ///
  /// In en, this message translates to:
  /// **'Money given back'**
  String get paymentRefunded;

  /// No description provided for @paymentConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get paymentConsultation;

  /// No description provided for @paymentMedicine.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get paymentMedicine;

  /// No description provided for @paymentCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentCash;

  /// No description provided for @paymentCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paymentCard;

  /// No description provided for @paymentBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get paymentBankTransfer;

  /// No description provided for @paymentOpen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment is open} other{{count} payments are open}}'**
  String paymentOpen(int count);

  /// No description provided for @paymentAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} BHD'**
  String paymentAmount(String amount);

  /// No description provided for @paymentLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{left} of {all} BHD'**
  String paymentLeftOf(String left, String all);

  /// No description provided for @notificationTypeLabelsPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get notificationTypeLabelsPaymentCancelled;

  /// No description provided for @notificationSentencesPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'A payment was entered by mistake and cancelled'**
  String get notificationSentencesPaymentCancelled;

  /// No description provided for @serverErrorPaymentReceiptCancelled.
  ///
  /// In en, this message translates to:
  /// **'This receipt was cancelled.'**
  String get serverErrorPaymentReceiptCancelled;

  /// No description provided for @serverErrorPaymentReceiptCancelTooLate.
  ///
  /// In en, this message translates to:
  /// **'A receipt can be cancelled only on the day of the payment. Give the money back instead.'**
  String get serverErrorPaymentReceiptCancelTooLate;

  /// No description provided for @serverErrorPaymentReceiptHasRefund.
  ///
  /// In en, this message translates to:
  /// **'Money of this receipt was already given back, so it can\'t be cancelled.'**
  String get serverErrorPaymentReceiptHasRefund;

  /// No description provided for @serverErrorPaymentReceiptNotFound.
  ///
  /// In en, this message translates to:
  /// **'Receipt not found.'**
  String get serverErrorPaymentReceiptNotFound;

  /// No description provided for @accountingNavBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get accountingNavBooks;

  /// No description provided for @accountingNavJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get accountingNavJournal;

  /// No description provided for @accountingNavReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get accountingNavReports;

  /// No description provided for @accountingNoOrganization.
  ///
  /// In en, this message translates to:
  /// **'Your account has no organization-wide role yet.'**
  String get accountingNoOrganization;

  /// No description provided for @accountingNoOrganizationHint.
  ///
  /// In en, this message translates to:
  /// **'An administrator grants the accountant role for an organization.'**
  String get accountingNoOrganizationHint;

  /// No description provided for @accountingLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not available for your role'**
  String get accountingLockedTitle;

  /// No description provided for @accountingLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Ask an administrator if you need this screen.'**
  String get accountingLockedHint;

  /// No description provided for @accountingBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get accountingBooksTitle;

  /// No description provided for @accountingBooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the month is going, next to the month before.'**
  String get accountingBooksSubtitle;

  /// No description provided for @accountingNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'The books are not set up yet'**
  String get accountingNotSetUp;

  /// No description provided for @accountingNotSetUpHint.
  ///
  /// In en, this message translates to:
  /// **'Set them up on the web: it creates the chart of accounts and opens this year.'**
  String get accountingNotSetUpHint;

  /// No description provided for @accountingRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get accountingRevenue;

  /// No description provided for @accountingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get accountingExpenses;

  /// No description provided for @accountingNetResult.
  ///
  /// In en, this message translates to:
  /// **'Net result'**
  String get accountingNetResult;

  /// No description provided for @accountingCashAndBank.
  ///
  /// In en, this message translates to:
  /// **'Cash and bank'**
  String get accountingCashAndBank;

  /// No description provided for @accountingEntriesPosted.
  ///
  /// In en, this message translates to:
  /// **'Entries posted'**
  String get accountingEntriesPosted;

  /// No description provided for @accountingDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts waiting'**
  String get accountingDrafts;

  /// No description provided for @accountingVersus.
  ///
  /// In en, this message translates to:
  /// **'vs {month}'**
  String accountingVersus(Object month);

  /// No description provided for @accountingTopRevenue.
  ///
  /// In en, this message translates to:
  /// **'Largest revenue'**
  String get accountingTopRevenue;

  /// No description provided for @accountingTopExpenses.
  ///
  /// In en, this message translates to:
  /// **'Largest expenses'**
  String get accountingTopExpenses;

  /// No description provided for @accountingNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing posted this month yet.'**
  String get accountingNothingYet;

  /// No description provided for @accountingJournalTitle.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get accountingJournalTitle;

  /// No description provided for @accountingJournalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Posted entries and drafts, newest first. Write and post them on the web.'**
  String get accountingJournalSubtitle;

  /// No description provided for @accountingJournalEmpty.
  ///
  /// In en, this message translates to:
  /// **'No journal entries yet.'**
  String get accountingJournalEmpty;

  /// No description provided for @accountingAllHospitals.
  ///
  /// In en, this message translates to:
  /// **'Whole organization'**
  String get accountingAllHospitals;

  /// No description provided for @accountingDebit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get accountingDebit;

  /// No description provided for @accountingCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get accountingCredit;

  /// No description provided for @accountingDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get accountingDraft;

  /// No description provided for @accountingPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get accountingPosted;

  /// No description provided for @accountingReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get accountingReversed;

  /// No description provided for @accountingReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get accountingReportsTitle;

  /// No description provided for @accountingReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Statements from posted entries, up to today (income this year).'**
  String get accountingReportsSubtitle;

  /// No description provided for @accountingTrialBalance.
  ///
  /// In en, this message translates to:
  /// **'Trial balance'**
  String get accountingTrialBalance;

  /// No description provided for @accountingIncomeStatement.
  ///
  /// In en, this message translates to:
  /// **'Income statement'**
  String get accountingIncomeStatement;

  /// No description provided for @accountingBalanceSheet.
  ///
  /// In en, this message translates to:
  /// **'Balance sheet'**
  String get accountingBalanceSheet;

  /// No description provided for @allergyTitle.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergyTitle;

  /// No description provided for @allergyNoneKnown.
  ///
  /// In en, this message translates to:
  /// **'No known allergies'**
  String get allergyNoneKnown;

  /// No description provided for @allergyNotAsked.
  ///
  /// In en, this message translates to:
  /// **'Nobody has asked about allergies'**
  String get allergyNotAsked;

  /// No description provided for @allergyNotAskedMine.
  ///
  /// In en, this message translates to:
  /// **'Tell your doctor or nurse about any allergy.'**
  String get allergyNotAskedMine;

  /// No description provided for @allergyLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Allergies could not be loaded'**
  String get allergyLoadFailed;

  /// No description provided for @allergyRecorded.
  ///
  /// In en, this message translates to:
  /// **'Allergies: {active}'**
  String allergyRecorded(Object active);

  /// No description provided for @allergyConfirmedBy.
  ///
  /// In en, this message translates to:
  /// **'Asked by {name} on {day}'**
  String allergyConfirmedBy(Object name, Object day);

  /// No description provided for @allergyRecordedBy.
  ///
  /// In en, this message translates to:
  /// **'Recorded by {name} on {day}'**
  String allergyRecordedBy(Object name, Object day);

  /// No description provided for @allergyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add allergy'**
  String get allergyAdd;

  /// No description provided for @allergyAdded.
  ///
  /// In en, this message translates to:
  /// **'Allergy recorded.'**
  String get allergyAdded;

  /// No description provided for @allergyKind.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get allergyKind;

  /// No description provided for @allergyKindsIngredient.
  ///
  /// In en, this message translates to:
  /// **'Medicine ingredient'**
  String get allergyKindsIngredient;

  /// No description provided for @allergyKindsGroup.
  ///
  /// In en, this message translates to:
  /// **'Group of ingredients'**
  String get allergyKindsGroup;

  /// No description provided for @allergyKindsWritten.
  ///
  /// In en, this message translates to:
  /// **'Not a medicine'**
  String get allergyKindsWritten;

  /// No description provided for @allergyChooseIngredient.
  ///
  /// In en, this message translates to:
  /// **'Choose an ingredient'**
  String get allergyChooseIngredient;

  /// No description provided for @allergyChooseGroup.
  ///
  /// In en, this message translates to:
  /// **'Choose a group'**
  String get allergyChooseGroup;

  /// No description provided for @allergyName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get allergyName;

  /// No description provided for @allergyWrittenHint.
  ///
  /// In en, this message translates to:
  /// **'A written name, such as latex, can\'t be compared with medicines.'**
  String get allergyWrittenHint;

  /// No description provided for @allergyReaction.
  ///
  /// In en, this message translates to:
  /// **'Reaction (optional)'**
  String get allergyReaction;

  /// No description provided for @allergySeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get allergySeverity;

  /// No description provided for @allergySeveritiesMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get allergySeveritiesMild;

  /// No description provided for @allergySeveritiesModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get allergySeveritiesModerate;

  /// No description provided for @allergySeveritiesSevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get allergySeveritiesSevere;

  /// No description provided for @allergySeveritiesUnknown.
  ///
  /// In en, this message translates to:
  /// **'Severity unknown'**
  String get allergySeveritiesUnknown;

  /// No description provided for @allergyClose.
  ///
  /// In en, this message translates to:
  /// **'Close allergy'**
  String get allergyClose;

  /// No description provided for @allergyCloseHint.
  ///
  /// In en, this message translates to:
  /// **'For an allergy that was wrong or is over. It stops blocking medicines and stays readable.'**
  String get allergyCloseHint;

  /// No description provided for @allergyReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get allergyReason;

  /// No description provided for @allergyClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get allergyClosed;

  /// No description provided for @allergyClosedDone.
  ///
  /// In en, this message translates to:
  /// **'Allergy closed.'**
  String get allergyClosedDone;

  /// No description provided for @allergyClosedBy.
  ///
  /// In en, this message translates to:
  /// **'Closed by {name} on {day}'**
  String allergyClosedBy(Object name, Object day);

  /// No description provided for @allergyCloseReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String allergyCloseReason(Object reason);

  /// No description provided for @allergyConfirmNone.
  ///
  /// In en, this message translates to:
  /// **'Confirm no known allergies'**
  String get allergyConfirmNone;

  /// No description provided for @allergyConfirmNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Only when the patient was asked and knows of none. Your name is saved with the answer.'**
  String get allergyConfirmNoneHint;

  /// No description provided for @allergyConfirmedNone.
  ///
  /// In en, this message translates to:
  /// **'No known allergies confirmed.'**
  String get allergyConfirmedNone;

  /// No description provided for @allergyMatch.
  ///
  /// In en, this message translates to:
  /// **'Allergy: {allergies}'**
  String allergyMatch(Object allergies);

  /// No description provided for @allergyRelated.
  ///
  /// In en, this message translates to:
  /// **'Related to an allergy: {allergies}'**
  String allergyRelated(Object allergies);

  /// No description provided for @allergyNoIngredients.
  ///
  /// In en, this message translates to:
  /// **'Not checked: this medicine has no ingredients yet'**
  String get allergyNoIngredients;

  /// No description provided for @allergyNotCheckedNotAsked.
  ///
  /// In en, this message translates to:
  /// **'Not checked: nobody has asked this patient about allergies'**
  String get allergyNotCheckedNotAsked;

  /// No description provided for @allergyNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Matches no recorded allergy'**
  String get allergyNoMatch;

  /// No description provided for @allergyNoMatch2.
  ///
  /// In en, this message translates to:
  /// **'No match found, but not compared: {written}'**
  String allergyNoMatch2(Object written);

  /// No description provided for @allergyCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'This medicine could not be checked'**
  String get allergyCheckFailed;

  /// No description provided for @allergyWhyNeeded.
  ///
  /// In en, this message translates to:
  /// **'Why is this medicine still needed?'**
  String get allergyWhyNeeded;

  /// No description provided for @allergyWhyNeededHint.
  ///
  /// In en, this message translates to:
  /// **'The pharmacist sees this too.'**
  String get allergyWhyNeededHint;

  /// No description provided for @allergyReasonOutdated.
  ///
  /// In en, this message translates to:
  /// **'You wrote this before another allergy was recorded. Read the allergies again.'**
  String get allergyReasonOutdated;

  /// No description provided for @allergyReasonKeep.
  ///
  /// In en, this message translates to:
  /// **'Reason still applies'**
  String get allergyReasonKeep;

  /// No description provided for @allergyPrescribedAnyway.
  ///
  /// In en, this message translates to:
  /// **'Prescribed despite an allergy: {reason}'**
  String allergyPrescribedAnyway(Object reason);

  /// No description provided for @allergyChecking.
  ///
  /// In en, this message translates to:
  /// **'Allergies are being checked. You can prescribe after that.'**
  String get allergyChecking;

  /// No description provided for @allergyCannotCheck.
  ///
  /// In en, this message translates to:
  /// **'Allergies can\'t be checked now, so nothing can be prescribed.'**
  String get allergyCannotCheck;

  /// No description provided for @allergyReasonNeeded.
  ///
  /// In en, this message translates to:
  /// **'Write why each medicine that matches an allergy is still needed, or change it.'**
  String get allergyReasonNeeded;

  /// No description provided for @appointmentListTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointmentListTitle;

  /// No description provided for @appointmentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No appointments yet.'**
  String get appointmentEmpty;

  /// No description provided for @appointmentEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'When the hospital confirms a request, it becomes an appointment.'**
  String get appointmentEmptyHint;

  /// No description provided for @appointmentCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get appointmentCancel;

  /// No description provided for @appointmentCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this appointment?'**
  String get appointmentCancelTitle;

  /// No description provided for @appointmentCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Tell the hospital why, so they can offer the time to someone else.'**
  String get appointmentCancelBody;

  /// No description provided for @appointmentCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get appointmentCancelConfirm;

  /// No description provided for @appointmentCancelReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get appointmentCancelReason;

  /// No description provided for @appointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled.'**
  String get appointmentCancelled;

  /// No description provided for @appointmentCancelWindow.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation'**
  String get appointmentCancelWindow;

  /// No description provided for @appointmentCancelWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'Cancellation closed'**
  String get appointmentCancelWindowClosed;

  /// No description provided for @appointmentStepRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get appointmentStepRequested;

  /// No description provided for @appointmentStepConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get appointmentStepConfirmed;

  /// No description provided for @appointmentStepCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get appointmentStepCheckedIn;

  /// No description provided for @appointmentStepCompleted.
  ///
  /// In en, this message translates to:
  /// **'Visit completed'**
  String get appointmentStepCompleted;

  /// No description provided for @appointmentStepCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get appointmentStepCancelled;

  /// No description provided for @appointmentStepMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get appointmentStepMissed;

  /// No description provided for @appointmentStepNotSeen.
  ///
  /// In en, this message translates to:
  /// **'Not seen'**
  String get appointmentStepNotSeen;

  /// No description provided for @attendanceNav.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendanceNav;

  /// No description provided for @attendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendanceTitle;

  /// No description provided for @attendanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clock in when you start and out when you leave, at the hospital you work at.'**
  String get attendanceSubtitle;

  /// No description provided for @attendanceNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'You do not work at this hospital, so there is nothing to clock in to here.'**
  String get attendanceNotAssigned;

  /// No description provided for @attendanceNoHours.
  ///
  /// In en, this message translates to:
  /// **'Your hospital has not set its working hours yet.'**
  String get attendanceNoHours;

  /// No description provided for @attendanceOffDay.
  ///
  /// In en, this message translates to:
  /// **'Today is not a working day here.'**
  String get attendanceOffDay;

  /// No description provided for @attendanceOnShift.
  ///
  /// In en, this message translates to:
  /// **'You have a shift today at {time}.'**
  String attendanceOnShift(Object time);

  /// No description provided for @attendanceOnLeave.
  ///
  /// In en, this message translates to:
  /// **'You are on {type} today.'**
  String attendanceOnLeave(Object type);

  /// No description provided for @attendanceClockIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in'**
  String get attendanceClockIn;

  /// No description provided for @attendanceClockOut.
  ///
  /// In en, this message translates to:
  /// **'Clock out'**
  String get attendanceClockOut;

  /// No description provided for @attendanceClockedIn.
  ///
  /// In en, this message translates to:
  /// **'Clocked in. Have a good day.'**
  String get attendanceClockedIn;

  /// No description provided for @attendanceClockedOut.
  ///
  /// In en, this message translates to:
  /// **'Clocked out. See you next time.'**
  String get attendanceClockedOut;

  /// No description provided for @attendanceInAt.
  ///
  /// In en, this message translates to:
  /// **'In at {time}'**
  String attendanceInAt(Object time);

  /// No description provided for @attendanceOutAt.
  ///
  /// In en, this message translates to:
  /// **'Out at {time}'**
  String attendanceOutAt(Object time);

  /// No description provided for @attendanceLate.
  ///
  /// In en, this message translates to:
  /// **'{minutes} late'**
  String attendanceLate(Object minutes);

  /// No description provided for @attendanceWorked.
  ///
  /// In en, this message translates to:
  /// **'{minutes} worked'**
  String attendanceWorked(Object minutes);

  /// No description provided for @attendanceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Last two weeks'**
  String get attendanceHistoryTitle;

  /// No description provided for @attendanceNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No days yet.'**
  String get attendanceNoHistory;

  /// No description provided for @attendanceTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'My team today'**
  String get attendanceTeamTitle;

  /// No description provided for @attendanceTeamLead.
  ///
  /// In en, this message translates to:
  /// **'The people who report to you at this hospital.'**
  String get attendanceTeamLead;

  /// No description provided for @attendanceExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected {time}'**
  String attendanceExpected(Object time);

  /// No description provided for @attendanceHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {rest} min'**
  String attendanceHoursMinutes(Object hours, Object rest);

  /// No description provided for @attendanceMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String attendanceMinutes(Object minutes);

  /// No description provided for @attendanceWeekDays1.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get attendanceWeekDays1;

  /// No description provided for @attendanceWeekDays2.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get attendanceWeekDays2;

  /// No description provided for @attendanceWeekDays3.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get attendanceWeekDays3;

  /// No description provided for @attendanceWeekDays4.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get attendanceWeekDays4;

  /// No description provided for @attendanceWeekDays5.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get attendanceWeekDays5;

  /// No description provided for @attendanceWeekDays6.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get attendanceWeekDays6;

  /// No description provided for @attendanceWeekDays7.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get attendanceWeekDays7;

  /// No description provided for @bookingWizardTitle.
  ///
  /// In en, this message translates to:
  /// **'Book a visit'**
  String get bookingWizardTitle;

  /// No description provided for @bookingStepHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get bookingStepHospital;

  /// No description provided for @bookingStepClinician.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get bookingStepClinician;

  /// No description provided for @bookingStepTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get bookingStepTime;

  /// No description provided for @bookingStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get bookingStepReview;

  /// No description provided for @bookingNoHospitals.
  ///
  /// In en, this message translates to:
  /// **'You are not enrolled at a hospital yet.'**
  String get bookingNoHospitals;

  /// No description provided for @bookingNoHospitalsHint.
  ///
  /// In en, this message translates to:
  /// **'Find a hospital near you and register as a patient, or ask its reception.'**
  String get bookingNoHospitalsHint;

  /// No description provided for @bookingOtherHospital.
  ///
  /// In en, this message translates to:
  /// **'Find another hospital'**
  String get bookingOtherHospital;

  /// No description provided for @bookingNoPrice.
  ///
  /// In en, this message translates to:
  /// **'This clinic hasn\'t set its price yet, so it can\'t be booked.'**
  String get bookingNoPrice;

  /// No description provided for @bookingSearchDoctor.
  ///
  /// In en, this message translates to:
  /// **'Search for a doctor'**
  String get bookingSearchDoctor;

  /// No description provided for @bookingYourDoctor.
  ///
  /// In en, this message translates to:
  /// **'Your doctor'**
  String get bookingYourDoctor;

  /// No description provided for @bookingNoDoctors.
  ///
  /// In en, this message translates to:
  /// **'No doctors here yet'**
  String get bookingNoDoctors;

  /// No description provided for @bookingNoDoctorsHint.
  ///
  /// In en, this message translates to:
  /// **'This hospital has no doctors that can be booked.'**
  String get bookingNoDoctorsHint;

  /// No description provided for @bookingNoDoctorMatch.
  ///
  /// In en, this message translates to:
  /// **'No doctor matches'**
  String get bookingNoDoctorMatch;

  /// No description provided for @bookingNoDoctorMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Try another name.'**
  String get bookingNoDoctorMatchHint;

  /// No description provided for @bookingClosedDay.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get bookingClosedDay;

  /// No description provided for @bookingPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get bookingPrice;

  /// No description provided for @bookingClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed: {reason}'**
  String bookingClosed(String reason);

  /// No description provided for @bookingGoInstead.
  ///
  /// In en, this message translates to:
  /// **'You can go to {hospital} instead.'**
  String bookingGoInstead(String hospital);

  /// No description provided for @bookingZoneNote.
  ///
  /// In en, this message translates to:
  /// **'Times are on the hospital\'s clock: {zone}'**
  String bookingZoneNote(String zone);

  /// No description provided for @priceNotSet.
  ///
  /// In en, this message translates to:
  /// **'Price not set yet'**
  String get priceNotSet;

  /// No description provided for @priceFreeConsultation.
  ///
  /// In en, this message translates to:
  /// **'Free consultation'**
  String get priceFreeConsultation;

  /// No description provided for @priceFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get priceFree;

  /// No description provided for @priceConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation {amount} BHD'**
  String priceConsultation(String amount);

  /// No description provided for @pricePaidThere.
  ///
  /// In en, this message translates to:
  /// **'{amount} BHD, paid at the hospital'**
  String pricePaidThere(String amount);

  /// No description provided for @appointmentCancelledByStaff.
  ///
  /// In en, this message translates to:
  /// **'The hospital cancelled this visit: {reason}'**
  String appointmentCancelledByStaff(String reason);

  /// No description provided for @appointmentCancelledAsAsked.
  ///
  /// In en, this message translates to:
  /// **'Cancelled as you asked: {reason}'**
  String appointmentCancelledAsAsked(String reason);

  /// No description provided for @appointmentClosedByHospital.
  ///
  /// In en, this message translates to:
  /// **'The hospital is closed on that day: {reason}'**
  String appointmentClosedByHospital(String reason);

  /// No description provided for @appointmentBookAgain.
  ///
  /// In en, this message translates to:
  /// **'Book again'**
  String get appointmentBookAgain;

  /// No description provided for @bookingDuration.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get bookingDuration;

  /// No description provided for @bookingMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String bookingMinutes(Object m);

  /// No description provided for @bookingReviewNote.
  ///
  /// In en, this message translates to:
  /// **'This is a request. The hospital still has to confirm it.'**
  String get bookingReviewNote;

  /// No description provided for @bookingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get bookingSubmit;

  /// No description provided for @bookingYourChoice.
  ///
  /// In en, this message translates to:
  /// **'Your choice'**
  String get bookingYourChoice;

  /// No description provided for @bookingTaken.
  ///
  /// In en, this message translates to:
  /// **'This time was just taken. Choose another.'**
  String get bookingTaken;

  /// No description provided for @bookingOffShift.
  ///
  /// In en, this message translates to:
  /// **'The doctor doesn\'t work at this time. Choose another.'**
  String get bookingOffShift;

  /// No description provided for @slotWeekBefore.
  ///
  /// In en, this message translates to:
  /// **'Week before'**
  String get slotWeekBefore;

  /// No description provided for @slotWeekAfter.
  ///
  /// In en, this message translates to:
  /// **'Week after'**
  String get slotWeekAfter;

  /// No description provided for @slotNext.
  ///
  /// In en, this message translates to:
  /// **'Next free time'**
  String get slotNext;

  /// No description provided for @slotFree.
  ///
  /// In en, this message translates to:
  /// **'{count} free'**
  String slotFree(Object count);

  /// No description provided for @slotNoneFree.
  ///
  /// In en, this message translates to:
  /// **'None free'**
  String get slotNoneFree;

  /// No description provided for @slotSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get slotSelected;

  /// No description provided for @slotHasOwn.
  ///
  /// In en, this message translates to:
  /// **'You have a visit or a request on this day'**
  String get slotHasOwn;

  /// No description provided for @slotNothingFree.
  ///
  /// In en, this message translates to:
  /// **'No free times on this day.'**
  String get slotNothingFree;

  /// No description provided for @slotNothingMine.
  ///
  /// In en, this message translates to:
  /// **'You have no visits or requests on this day.'**
  String get slotNothingMine;

  /// No description provided for @slotNothingAtAll.
  ///
  /// In en, this message translates to:
  /// **'No times yet. Choose another doctor, or call the hospital.'**
  String get slotNothingAtAll;

  /// No description provided for @slotFilterFree.
  ///
  /// In en, this message translates to:
  /// **'Available ({count})'**
  String slotFilterFree(Object count);

  /// No description provided for @slotFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String slotFilterAll(Object count);

  /// No description provided for @slotFilterMine.
  ///
  /// In en, this message translates to:
  /// **'My visits ({count})'**
  String slotFilterMine(Object count);

  /// No description provided for @slotMyVisit.
  ///
  /// In en, this message translates to:
  /// **'My visit'**
  String get slotMyVisit;

  /// No description provided for @slotMyRequest.
  ///
  /// In en, this message translates to:
  /// **'My request'**
  String get slotMyRequest;

  /// No description provided for @slotCurrent.
  ///
  /// In en, this message translates to:
  /// **'Old time'**
  String get slotCurrent;

  /// No description provided for @slotUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get slotUnavailable;

  /// No description provided for @slotMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get slotMorning;

  /// No description provided for @slotAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get slotAfternoon;

  /// No description provided for @slotEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get slotEvening;

  /// No description provided for @bookingSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Request sent. You will see it here once staff decide.'**
  String get bookingSubmitted;

  /// No description provided for @bookingListTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get bookingListTitle;

  /// No description provided for @bookingEmptyList.
  ///
  /// In en, this message translates to:
  /// **'No booking requests yet.'**
  String get bookingEmptyList;

  /// No description provided for @bookingEmptyListHint.
  ///
  /// In en, this message translates to:
  /// **'Book a visit and it will show up here.'**
  String get bookingEmptyListHint;

  /// No description provided for @bookingBookNow.
  ///
  /// In en, this message translates to:
  /// **'Book a visit'**
  String get bookingBookNow;

  /// No description provided for @bookingWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get bookingWithdraw;

  /// No description provided for @bookingCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this request?'**
  String get bookingCancelTitle;

  /// No description provided for @bookingCancelBody.
  ///
  /// In en, this message translates to:
  /// **'The hospital will no longer see it.'**
  String get bookingCancelBody;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn.'**
  String get bookingCancelled;

  /// No description provided for @bookingRejectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Reason given'**
  String get bookingRejectedBecause;

  /// No description provided for @bookingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get bookingBack;

  /// No description provided for @bookingNext.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get bookingNext;

  /// No description provided for @careModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get careModeLabel;

  /// No description provided for @careModeWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get careModeWork;

  /// No description provided for @careModeCare.
  ///
  /// In en, this message translates to:
  /// **'My care'**
  String get careModeCare;

  /// No description provided for @careModeRegister.
  ///
  /// In en, this message translates to:
  /// **'Register as a patient here'**
  String get careModeRegister;

  /// No description provided for @careModeRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered here'**
  String get careModeRegistered;

  /// No description provided for @careModeDone.
  ///
  /// In en, this message translates to:
  /// **'You are registered as a patient at {hospital}.'**
  String careModeDone(Object hospital);

  /// No description provided for @careModeFindHospitals.
  ///
  /// In en, this message translates to:
  /// **'Find a hospital'**
  String get careModeFindHospitals;

  /// No description provided for @careModeBackToApp.
  ///
  /// In en, this message translates to:
  /// **'Back to CareTrack'**
  String get careModeBackToApp;

  /// No description provided for @careModeHospitals.
  ///
  /// In en, this message translates to:
  /// **'Hospitals near you'**
  String get careModeHospitals;

  /// No description provided for @careModeNoResidence.
  ///
  /// In en, this message translates to:
  /// **'We do not know where you live yet'**
  String get careModeNoResidence;

  /// No description provided for @careModeNoResidenceHint.
  ///
  /// In en, this message translates to:
  /// **'Use Find a hospital to search every hospital by country and city, and register there.'**
  String get careModeNoResidenceHint;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatTitle;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatEmpty;

  /// No description provided for @chatEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Start one with someone at your hospital.'**
  String get chatEmptyHint;

  /// No description provided for @chatNewConversation.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get chatNewConversation;

  /// No description provided for @chatChooseHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get chatChooseHospital;

  /// No description provided for @chatSearchPeople.
  ///
  /// In en, this message translates to:
  /// **'Search people'**
  String get chatSearchPeople;

  /// No description provided for @chatAbout.
  ///
  /// In en, this message translates to:
  /// **'{name} · about {child}'**
  String chatAbout(Object name, Object child);

  /// No description provided for @chatGuardianOf.
  ///
  /// In en, this message translates to:
  /// **'Guardian of {child}'**
  String chatGuardianOf(Object child);

  /// No description provided for @chatPatientSupport.
  ///
  /// In en, this message translates to:
  /// **'Message patient support'**
  String get chatPatientSupport;

  /// No description provided for @chatNoContacts.
  ///
  /// In en, this message translates to:
  /// **'Nobody you can reach yet'**
  String get chatNoContacts;

  /// No description provided for @chatTyping.
  ///
  /// In en, this message translates to:
  /// **'is typing'**
  String get chatTyping;

  /// No description provided for @chatAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach a file'**
  String get chatAttach;

  /// No description provided for @chatCheckingFile.
  ///
  /// In en, this message translates to:
  /// **'Checking the file'**
  String get chatCheckingFile;

  /// No description provided for @chatUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload this file'**
  String get chatUploadFailed;

  /// No description provided for @chatRemoveUpload.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get chatRemoveUpload;

  /// No description provided for @chatEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get chatEdit;

  /// No description provided for @chatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get chatDelete;

  /// No description provided for @chatHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Earlier versions'**
  String get chatHistoryTitle;

  /// No description provided for @chatMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get chatMute;

  /// No description provided for @chatUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get chatUnmute;

  /// No description provided for @chatHide.
  ///
  /// In en, this message translates to:
  /// **'Hide conversation'**
  String get chatHide;

  /// No description provided for @chatNoRecipients.
  ///
  /// In en, this message translates to:
  /// **'Nobody in this conversation can receive messages now.'**
  String get chatNoRecipients;

  /// No description provided for @chatDuplicateKey.
  ///
  /// In en, this message translates to:
  /// **'This message could not be sent. Please write it again.'**
  String get chatDuplicateKey;

  /// No description provided for @chatNotAtHospital.
  ///
  /// In en, this message translates to:
  /// **'You are not part of this hospital.'**
  String get chatNotAtHospital;

  /// No description provided for @chatSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{You are sending very fast. Your message goes out in 1 second.} other{You are sending very fast. Your message goes out in {seconds} seconds.}}'**
  String chatSeconds(int seconds);

  /// No description provided for @chatKindsStaff.
  ///
  /// In en, this message translates to:
  /// **'Colleague'**
  String get chatKindsStaff;

  /// No description provided for @chatKindsPatientCare.
  ///
  /// In en, this message translates to:
  /// **'Care team'**
  String get chatKindsPatientCare;

  /// No description provided for @chatKindsPatientSupport.
  ///
  /// In en, this message translates to:
  /// **'Patient support'**
  String get chatKindsPatientSupport;

  /// No description provided for @chatOpen.
  ///
  /// In en, this message translates to:
  /// **'Open messages'**
  String get chatOpen;

  /// No description provided for @chatComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get chatComposerHint;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @chatReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chatReply;

  /// No description provided for @chatReplyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to'**
  String get chatReplyingTo;

  /// No description provided for @chatCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get chatCancel;

  /// No description provided for @chatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get chatSending;

  /// No description provided for @chatNotSent.
  ///
  /// In en, this message translates to:
  /// **'Not sent'**
  String get chatNotSent;

  /// No description provided for @chatRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get chatRetry;

  /// No description provided for @chatDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted'**
  String get chatDeleted;

  /// No description provided for @chatEdited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get chatEdited;

  /// No description provided for @chatAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get chatAttachments;

  /// No description provided for @chatLoadOlder.
  ///
  /// In en, this message translates to:
  /// **'Show earlier messages'**
  String get chatLoadOlder;

  /// No description provided for @chatLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this conversation.'**
  String get chatLoadFailed;

  /// No description provided for @chatDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get chatDelivered;

  /// No description provided for @chatRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatRead;

  /// No description provided for @chatSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatSent;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get commonGenericError;

  /// No description provided for @commonOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Check your connection.'**
  String get commonOffline;

  /// No description provided for @commonSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Please sign in again.'**
  String get commonSessionExpired;

  /// No description provided for @commonForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this.'**
  String get commonForbidden;

  /// No description provided for @commonSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get commonSignIn;

  /// No description provided for @commonSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get commonSignOut;

  /// No description provided for @commonSignInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your hospital account to see and book your visits.'**
  String get commonSignInIntro;

  /// No description provided for @commonSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in did not complete. Please try again.'**
  String get commonSignInFailed;

  /// No description provided for @commonSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{Too many requests. Try again in 1 second.} other{Too many requests. Try again in {seconds} seconds.}}'**
  String commonSeconds(int seconds);

  /// No description provided for @commonYears.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year} other{{years} years}}'**
  String commonYears(int years);

  /// No description provided for @commonMonths.
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =1{1 month} other{{months} months}}'**
  String commonMonths(int months);

  /// No description provided for @commonShortMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String commonShortMinutes(Object minutes);

  /// No description provided for @commonShortHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String commonShortHours(Object hours, Object minutes);

  /// No description provided for @commonShortDays.
  ///
  /// In en, this message translates to:
  /// **'{days} d {hours} h'**
  String commonShortDays(Object days, Object hours);

  /// No description provided for @commonLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get commonLanguage;

  /// No description provided for @commonLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Used on every device you sign in on.'**
  String get commonLanguageHint;

  /// No description provided for @commonLanguageNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The language could not be saved to your account. It is used on this device.'**
  String get commonLanguageNotSaved;

  /// No description provided for @commonKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get commonKeep;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonToggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Switch light or dark theme'**
  String get commonToggleTheme;

  /// No description provided for @commonHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get commonHospital;

  /// No description provided for @commonLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get commonLoadMore;

  /// No description provided for @commonNavHome.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get commonNavHome;

  /// No description provided for @commonNavBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get commonNavBook;

  /// No description provided for @commonNavRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get commonNavRequests;

  /// No description provided for @commonNavVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get commonNavVisits;

  /// No description provided for @commonErrorCodesActingNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You cannot do this for this child here.'**
  String get commonErrorCodesActingNotAllowed;

  /// No description provided for @commonErrorCodesBirthDateKnown.
  ///
  /// In en, this message translates to:
  /// **'Your birth date is already known. Ask your hospital to correct it.'**
  String get commonErrorCodesBirthDateKnown;

  /// No description provided for @commonErrorCodesBirthDateRequired.
  ///
  /// In en, this message translates to:
  /// **'A birth date is needed first.'**
  String get commonErrorCodesBirthDateRequired;

  /// No description provided for @commonErrorCodesChildIsAdult.
  ///
  /// In en, this message translates to:
  /// **'This person is old enough to manage their own care.'**
  String get commonErrorCodesChildIsAdult;

  /// No description provided for @commonErrorCodesGuardianshipExists.
  ///
  /// In en, this message translates to:
  /// **'You already asked for this child at this hospital.'**
  String get commonErrorCodesGuardianshipExists;

  /// No description provided for @commonErrorCodesGuardianshipLimit.
  ///
  /// In en, this message translates to:
  /// **'There are too many waiting requests, or this child already has four guardians.'**
  String get commonErrorCodesGuardianshipLimit;

  /// No description provided for @commonErrorCodesGuardianshipNotFound.
  ///
  /// In en, this message translates to:
  /// **'This request is not there any more.'**
  String get commonErrorCodesGuardianshipNotFound;

  /// No description provided for @commonErrorCodesGuardianshipStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This request was already decided or has ended.'**
  String get commonErrorCodesGuardianshipStateInvalid;

  /// No description provided for @commonErrorCodesUnderAge.
  ///
  /// In en, this message translates to:
  /// **'A parent or guardian looks after your care here.'**
  String get commonErrorCodesUnderAge;

  /// No description provided for @commonErrorCodesVisitHidingInvalid.
  ///
  /// In en, this message translates to:
  /// **'Only a visit of a child can be hidden from the guardians.'**
  String get commonErrorCodesVisitHidingInvalid;

  /// No description provided for @commonErrorCodesRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Try again in a moment.'**
  String get commonErrorCodesRateLimited;

  /// No description provided for @commonErrorCodesHospitalClosedThen.
  ///
  /// In en, this message translates to:
  /// **'The hospital is closed at that time. Choose another time.'**
  String get commonErrorCodesHospitalClosedThen;

  /// No description provided for @commonErrorCodesPriceChanged.
  ///
  /// In en, this message translates to:
  /// **'The price has changed. Check it before you send.'**
  String get commonErrorCodesPriceChanged;

  /// No description provided for @commonErrorCodesPriceNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The hospital hasn\'t set this price yet.'**
  String get commonErrorCodesPriceNotConfigured;

  /// No description provided for @commonErrorCodesClosureImpactChanged.
  ///
  /// In en, this message translates to:
  /// **'The number of visits on that day has changed. Check it again.'**
  String get commonErrorCodesClosureImpactChanged;

  /// No description provided for @commonErrorCodesBookingIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a future time of at most two hours.'**
  String get commonErrorCodesBookingIntervalInvalid;

  /// No description provided for @commonErrorCodesClinicianHospitalRoleRequired.
  ///
  /// In en, this message translates to:
  /// **'This doctor cannot take bookings here right now.'**
  String get commonErrorCodesClinicianHospitalRoleRequired;

  /// No description provided for @commonErrorCodesCancellationWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'The cancellation window for this appointment has closed.'**
  String get commonErrorCodesCancellationWindowClosed;

  /// No description provided for @commonErrorCodesVersionConflict.
  ///
  /// In en, this message translates to:
  /// **'This changed meanwhile. The latest version is now shown.'**
  String get commonErrorCodesVersionConflict;

  /// No description provided for @commonErrorCodesBookingStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This request can no longer be changed.'**
  String get commonErrorCodesBookingStateInvalid;

  /// No description provided for @commonErrorCodesAppointmentStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This appointment can no longer be changed.'**
  String get commonErrorCodesAppointmentStateInvalid;

  /// No description provided for @commonErrorCodesBookingOverlap.
  ///
  /// In en, this message translates to:
  /// **'You already have a waiting request at this time.'**
  String get commonErrorCodesBookingOverlap;

  /// No description provided for @commonErrorCodesSlotUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This time is already taken. Please choose another.'**
  String get commonErrorCodesSlotUnavailable;

  /// No description provided for @commonErrorCodesCheckInWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'Check-in opens 30 minutes before the visit and closes when it ends.'**
  String get commonErrorCodesCheckInWindowClosed;

  /// No description provided for @commonErrorCodesNoShowTooEarly.
  ///
  /// In en, this message translates to:
  /// **'A missed visit can be recorded 30 minutes after it ends.'**
  String get commonErrorCodesNoShowTooEarly;

  /// No description provided for @commonErrorCodesNotSeenTooEarly.
  ///
  /// In en, this message translates to:
  /// **'The consultation can still start; try again after the late-start grace.'**
  String get commonErrorCodesNotSeenTooEarly;

  /// No description provided for @commonErrorCodesClinicianOffShift.
  ///
  /// In en, this message translates to:
  /// **'The doctor has no shift covering this time. Add one on the Shifts tab first, or decline.'**
  String get commonErrorCodesClinicianOffShift;

  /// No description provided for @commonErrorCodesClinicianRoleEnded.
  ///
  /// In en, this message translates to:
  /// **'This doctor no longer takes consultations here.'**
  String get commonErrorCodesClinicianRoleEnded;

  /// No description provided for @commonErrorCodesPatientAccountInactive.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s account is not active.'**
  String get commonErrorCodesPatientAccountInactive;

  /// No description provided for @commonErrorCodesIdempotencyConflict.
  ///
  /// In en, this message translates to:
  /// **'This request was already decided by someone else.'**
  String get commonErrorCodesIdempotencyConflict;

  /// No description provided for @commonErrorCodesIdempotencyKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'The request could not be sent safely. Please try again.'**
  String get commonErrorCodesIdempotencyKeyInvalid;

  /// No description provided for @commonErrorCodesLeaveBalanceExceeded.
  ///
  /// In en, this message translates to:
  /// **'Not enough days of this leave left this year.'**
  String get commonErrorCodesLeaveBalanceExceeded;

  /// No description provided for @commonErrorCodesLeaveDatesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose days within one year, at most 90 days, starting no more than 30 days ago.'**
  String get commonErrorCodesLeaveDatesInvalid;

  /// No description provided for @commonErrorCodesLeaveOverlap.
  ///
  /// In en, this message translates to:
  /// **'You already have leave requested or approved on some of these days.'**
  String get commonErrorCodesLeaveOverlap;

  /// No description provided for @commonErrorCodesLeaveStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This leave request can no longer be changed.'**
  String get commonErrorCodesLeaveStateInvalid;

  /// No description provided for @commonErrorCodesLeaveNotEmployed.
  ///
  /// In en, this message translates to:
  /// **'Leave is for people employed in this organization.'**
  String get commonErrorCodesLeaveNotEmployed;

  /// No description provided for @commonErrorCodesLeaveDeciderInvalid.
  ///
  /// In en, this message translates to:
  /// **'Only their manager or HR decides this request.'**
  String get commonErrorCodesLeaveDeciderInvalid;

  /// No description provided for @commonErrorCodesSickNoteInUse.
  ///
  /// In en, this message translates to:
  /// **'This sick note is already on another leave request.'**
  String get commonErrorCodesSickNoteInUse;

  /// No description provided for @commonErrorCodesSickNoteNotFound.
  ///
  /// In en, this message translates to:
  /// **'This sick note was not found among your documents.'**
  String get commonErrorCodesSickNoteNotFound;

  /// No description provided for @commonErrorCodesAttendanceAlreadyIn.
  ///
  /// In en, this message translates to:
  /// **'You already clocked in today.'**
  String get commonErrorCodesAttendanceAlreadyIn;

  /// No description provided for @commonErrorCodesAttendanceNotIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in first.'**
  String get commonErrorCodesAttendanceNotIn;

  /// No description provided for @commonErrorCodesAttendanceOnLeave.
  ///
  /// In en, this message translates to:
  /// **'You are on approved leave today.'**
  String get commonErrorCodesAttendanceOnLeave;

  /// No description provided for @commonErrorCodesAttendanceUseShift.
  ///
  /// In en, this message translates to:
  /// **'You have a shift today; clock in to the shift.'**
  String get commonErrorCodesAttendanceUseShift;

  /// No description provided for @commonErrorCodesClockInWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'Clock-in opens 30 minutes before the shift and closes when it ends.'**
  String get commonErrorCodesClockInWindowClosed;

  /// No description provided for @commonErrorCodesAttendanceAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'You have already clocked in to this shift.'**
  String get commonErrorCodesAttendanceAlreadyRecorded;

  /// No description provided for @commonErrorCodesAttendanceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Clock in to this shift first.'**
  String get commonErrorCodesAttendanceNotFound;

  /// No description provided for @commonErrorCodesAttendanceStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'You have already clocked out of this shift.'**
  String get commonErrorCodesAttendanceStateInvalid;

  /// No description provided for @commonErrorCodesRoomCheckOutRequired.
  ///
  /// In en, this message translates to:
  /// **'Check out of your room first, then clock out.'**
  String get commonErrorCodesRoomCheckOutRequired;

  /// No description provided for @commonErrorCodesShiftNotFound.
  ///
  /// In en, this message translates to:
  /// **'This shift is no longer on the schedule.'**
  String get commonErrorCodesShiftNotFound;

  /// No description provided for @commonErrorCodesHospitalInactive.
  ///
  /// In en, this message translates to:
  /// **'This hospital is not active right now.'**
  String get commonErrorCodesHospitalInactive;

  /// No description provided for @commonErrorCodesStaffRequestStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This staff request can no longer be changed.'**
  String get commonErrorCodesStaffRequestStateInvalid;

  /// No description provided for @commonErrorCodesStaffRequestSelfDecision.
  ///
  /// In en, this message translates to:
  /// **'HR decides this request, never the person who raised it.'**
  String get commonErrorCodesStaffRequestSelfDecision;

  /// No description provided for @commonErrorCodesStaffRequestNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Say why the request is rejected.'**
  String get commonErrorCodesStaffRequestNoteRequired;

  /// No description provided for @commonErrorCodesStaffRequestDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already have a waiting request of this type.'**
  String get commonErrorCodesStaffRequestDuplicate;

  /// No description provided for @commonErrorCodesStaffRequestNotEmployed.
  ///
  /// In en, this message translates to:
  /// **'Staff requests are for people employed in this organization.'**
  String get commonErrorCodesStaffRequestNotEmployed;

  /// No description provided for @commonErrorCodesMediaNotFound.
  ///
  /// In en, this message translates to:
  /// **'This file is not available.'**
  String get commonErrorCodesMediaNotFound;

  /// No description provided for @commonErrorCodesMediaSizeInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file is empty or larger than 10 MB.'**
  String get commonErrorCodesMediaSizeInvalid;

  /// No description provided for @commonErrorCodesMediaTypeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Only PNG, JPEG and PDF files can be added.'**
  String get commonErrorCodesMediaTypeInvalid;

  /// No description provided for @commonErrorCodesMediaUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This file has not been checked yet.'**
  String get commonErrorCodesMediaUnavailable;

  /// No description provided for @commonErrorCodesMediaUnsafe.
  ///
  /// In en, this message translates to:
  /// **'This file may be harmful and was not saved.'**
  String get commonErrorCodesMediaUnsafe;

  /// No description provided for @commonErrorCodesChatAttachmentInvalid.
  ///
  /// In en, this message translates to:
  /// **'This attachment cannot be used here.'**
  String get commonErrorCodesChatAttachmentInvalid;

  /// No description provided for @commonErrorCodesChatNoActiveRecipient.
  ///
  /// In en, this message translates to:
  /// **'Nobody in this conversation can receive messages now.'**
  String get commonErrorCodesChatNoActiveRecipient;

  /// No description provided for @commonErrorCodesChatNotAtHospital.
  ///
  /// In en, this message translates to:
  /// **'You are not part of this hospital.'**
  String get commonErrorCodesChatNotAtHospital;

  /// No description provided for @commonErrorCodesStaffClockInRequired.
  ///
  /// In en, this message translates to:
  /// **'Clock in to your shift first.'**
  String get commonErrorCodesStaffClockInRequired;

  /// No description provided for @commonErrorCodesCoverageWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'This room is not yours at this time.'**
  String get commonErrorCodesCoverageWindowClosed;

  /// No description provided for @commonErrorCodesRoomOccupiedByStaff.
  ///
  /// In en, this message translates to:
  /// **'Another clinician is still in this room.'**
  String get commonErrorCodesRoomOccupiedByStaff;

  /// No description provided for @commonErrorCodesCoverageStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This room has already been checked in or out.'**
  String get commonErrorCodesCoverageStateInvalid;

  /// No description provided for @commonErrorCodesRoomInactive.
  ///
  /// In en, this message translates to:
  /// **'This room is not in use.'**
  String get commonErrorCodesRoomInactive;

  /// No description provided for @commonErrorCodesRoomCoverageRequired.
  ///
  /// In en, this message translates to:
  /// **'Check in to your room first.'**
  String get commonErrorCodesRoomCoverageRequired;

  /// No description provided for @commonErrorCodesRoomOccupiedByPatient.
  ///
  /// In en, this message translates to:
  /// **'Finish the visit already open in this room first.'**
  String get commonErrorCodesRoomOccupiedByPatient;

  /// No description provided for @commonErrorCodesSessionStartWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'This visit can\'t be started now.'**
  String get commonErrorCodesSessionStartWindowClosed;

  /// No description provided for @commonErrorCodesSessionAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This visit has already started.'**
  String get commonErrorCodesSessionAlreadyExists;

  /// No description provided for @commonErrorCodesSessionStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This visit is already finished.'**
  String get commonErrorCodesSessionStateInvalid;

  /// No description provided for @commonErrorCodesSessionHandoverRequired.
  ///
  /// In en, this message translates to:
  /// **'Finish the visit or hand it over before leaving the room.'**
  String get commonErrorCodesSessionHandoverRequired;

  /// No description provided for @commonErrorCodesSuccessorRoomCoverageRequired.
  ///
  /// In en, this message translates to:
  /// **'The other doctor has to check in to this room first.'**
  String get commonErrorCodesSuccessorRoomCoverageRequired;

  /// No description provided for @commonErrorCodesSuccessorNotFree.
  ///
  /// In en, this message translates to:
  /// **'This doctor is not free now: in another room or visit, not at work, or not on the care team.'**
  String get commonErrorCodesSuccessorNotFree;

  /// No description provided for @commonErrorCodesTakeoverAlreadyWaiting.
  ///
  /// In en, this message translates to:
  /// **'Another doctor was already asked. Withdraw that request first.'**
  String get commonErrorCodesTakeoverAlreadyWaiting;

  /// No description provided for @commonErrorCodesTakeoverNotFound.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer waiting.'**
  String get commonErrorCodesTakeoverNotFound;

  /// No description provided for @commonErrorCodesTakeoverNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'The planned time in this room is over. The next doctor can check in to the room and get the visit.'**
  String get commonErrorCodesTakeoverNotNeeded;

  /// No description provided for @commonErrorCodesTakeoverStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer waiting.'**
  String get commonErrorCodesTakeoverStateInvalid;

  /// No description provided for @commonErrorCodesTreatmentTypeInactive.
  ///
  /// In en, this message translates to:
  /// **'This treatment is no longer offered.'**
  String get commonErrorCodesTreatmentTypeInactive;

  /// No description provided for @commonErrorCodesSessionNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Finish the visit before prescribing.'**
  String get commonErrorCodesSessionNotCompleted;

  /// No description provided for @commonErrorCodesPrescriptionDuplicateMedicine.
  ///
  /// In en, this message translates to:
  /// **'This medicine is already on the prescription.'**
  String get commonErrorCodesPrescriptionDuplicateMedicine;

  /// No description provided for @commonErrorCodesMedicineNotAuthorizedAtHospital.
  ///
  /// In en, this message translates to:
  /// **'This medicine can\'t be prescribed at this hospital.'**
  String get commonErrorCodesMedicineNotAuthorizedAtHospital;

  /// No description provided for @commonErrorCodesPrescriptionStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This prescription can\'t be changed any more.'**
  String get commonErrorCodesPrescriptionStateInvalid;

  /// No description provided for @commonErrorCodesLicenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Semi-controlled medicines need a valid licence that allows them. Ask HR.'**
  String get commonErrorCodesLicenceRequired;

  /// No description provided for @commonErrorCodesMedicineControlled.
  ///
  /// In en, this message translates to:
  /// **'Only possible on the Ministry of Health\'s own form.'**
  String get commonErrorCodesMedicineControlled;

  /// No description provided for @commonErrorCodesPickupAlreadyAttended.
  ///
  /// In en, this message translates to:
  /// **'This patient is being served at a pharmacy now.'**
  String get commonErrorCodesPickupAlreadyAttended;

  /// No description provided for @commonErrorCodesPrescriptionAllergy.
  ///
  /// In en, this message translates to:
  /// **'Not saved: a medicine matches an allergy. Write why it is still needed, or change it.'**
  String get commonErrorCodesPrescriptionAllergy;

  /// No description provided for @commonErrorCodesAllergyExists.
  ///
  /// In en, this message translates to:
  /// **'This allergy is already recorded.'**
  String get commonErrorCodesAllergyExists;

  /// No description provided for @commonErrorCodesAllergyActive.
  ///
  /// In en, this message translates to:
  /// **'This patient has an active allergy. The latest list is now shown.'**
  String get commonErrorCodesAllergyActive;

  /// No description provided for @commonErrorCodesAllergyClosed.
  ///
  /// In en, this message translates to:
  /// **'This allergy was already closed.'**
  String get commonErrorCodesAllergyClosed;

  /// No description provided for @commonErrorCodesAllergyLimitReached.
  ///
  /// In en, this message translates to:
  /// **'This patient already has 100 allergies recorded.'**
  String get commonErrorCodesAllergyLimitReached;

  /// No description provided for @commonErrorCodesAllergyNotFound.
  ///
  /// In en, this message translates to:
  /// **'This allergy was not found.'**
  String get commonErrorCodesAllergyNotFound;

  /// No description provided for @commonErrorCodesAllergyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose one ingredient or group, or write a name.'**
  String get commonErrorCodesAllergyInvalid;

  /// No description provided for @commonErrorCodesIngredientNotFound.
  ///
  /// In en, this message translates to:
  /// **'This is no longer on the hospital\'s list. Choose another.'**
  String get commonErrorCodesIngredientNotFound;

  /// No description provided for @commonErrorCodesTestOrderDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This test is already ordered for this visit and is not done yet.'**
  String get commonErrorCodesTestOrderDuplicate;

  /// No description provided for @commonErrorCodesTestOrderNotFound.
  ///
  /// In en, this message translates to:
  /// **'This test was not found.'**
  String get commonErrorCodesTestOrderNotFound;

  /// No description provided for @commonErrorCodesTestOrderStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This test changed meanwhile. The latest is now shown.'**
  String get commonErrorCodesTestOrderStateInvalid;

  /// No description provided for @commonErrorCodesTestResultReviewed.
  ///
  /// In en, this message translates to:
  /// **'Another doctor already reviewed this result.'**
  String get commonErrorCodesTestResultReviewed;

  /// No description provided for @commonErrorCodesTestTypeInactive.
  ///
  /// In en, this message translates to:
  /// **'A chosen test is no longer offered. Remove it, or choose another.'**
  String get commonErrorCodesTestTypeInactive;

  /// No description provided for @commonErrorCodesTestTypeNotFound.
  ///
  /// In en, this message translates to:
  /// **'This test is no longer on the list.'**
  String get commonErrorCodesTestTypeNotFound;

  /// No description provided for @commonErrorCodesShiftOverlap.
  ///
  /// In en, this message translates to:
  /// **'This person already has a shift that overlaps this time.'**
  String get commonErrorCodesShiftOverlap;

  /// No description provided for @commonErrorCodesShiftIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'A shift must start in the future and last at most 24 hours.'**
  String get commonErrorCodesShiftIntervalInvalid;

  /// No description provided for @commonErrorCodesShiftStarted.
  ///
  /// In en, this message translates to:
  /// **'This shift has already started, so it stays on record.'**
  String get commonErrorCodesShiftStarted;

  /// No description provided for @commonErrorCodesShiftInUse.
  ///
  /// In en, this message translates to:
  /// **'Visits or room cover are booked in this shift. Move or cancel them first.'**
  String get commonErrorCodesShiftInUse;

  /// No description provided for @commonErrorCodesClinicianNotFound.
  ///
  /// In en, this message translates to:
  /// **'This person is not an active doctor or nurse.'**
  String get commonErrorCodesClinicianNotFound;

  /// No description provided for @commonErrorCodesSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to save your data.'**
  String get commonErrorCodesSignInAgain;

  /// No description provided for @commonErrorCodesPrivacyRequestAlreadyWaiting.
  ///
  /// In en, this message translates to:
  /// **'You already have a request of this kind. You can send another after the answer.'**
  String get commonErrorCodesPrivacyRequestAlreadyWaiting;

  /// No description provided for @commonErrorCodesPrivacyRequestStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This request was already answered or withdrawn.'**
  String get commonErrorCodesPrivacyRequestStateInvalid;

  /// No description provided for @commonErrorCodesSignUpRequired.
  ///
  /// In en, this message translates to:
  /// **'This sign-in has no CareTrack account yet. Finish signing up to use the app.'**
  String get commonErrorCodesSignUpRequired;

  /// No description provided for @commonErrorCodesSignUpAlreadyDone.
  ///
  /// In en, this message translates to:
  /// **'This sign-in already has a CareTrack account.'**
  String get commonErrorCodesSignUpAlreadyDone;

  /// No description provided for @commonErrorCodesInvitationEmailUnverified.
  ///
  /// In en, this message translates to:
  /// **'Verify your email from your inbox, then sign in again.'**
  String get commonErrorCodesInvitationEmailUnverified;

  /// No description provided for @commonErrorCodesResidenceCityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a city in the country you live in.'**
  String get commonErrorCodesResidenceCityInvalid;

  /// No description provided for @commonErrorCodesHospitalNotFound.
  ///
  /// In en, this message translates to:
  /// **'This hospital is no longer available. Please choose another.'**
  String get commonErrorCodesHospitalNotFound;

  /// No description provided for @documentNavDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentNavDocuments;

  /// No description provided for @documentNavVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get documentNavVisits;

  /// No description provided for @documentMyDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentMyDocumentsTitle;

  /// No description provided for @documentMyDocumentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reports, certificates and letters your care team issued.'**
  String get documentMyDocumentsSubtitle;

  /// No description provided for @documentMyDocumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents yet.'**
  String get documentMyDocumentsEmpty;

  /// No description provided for @documentMyDocumentsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Documents your doctor or nurse issues after a visit appear here.'**
  String get documentMyDocumentsEmptyHint;

  /// No description provided for @documentIssuedBy.
  ///
  /// In en, this message translates to:
  /// **'Issued by {name}'**
  String documentIssuedBy(Object name);

  /// No description provided for @documentVisitsTitle.
  ///
  /// In en, this message translates to:
  /// **'My visits'**
  String get documentVisitsTitle;

  /// No description provided for @documentVisitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your visits here and the documents written for them. Write documents on the web.'**
  String get documentVisitsSubtitle;

  /// No description provided for @documentVisitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No visits yet.'**
  String get documentVisitsEmpty;

  /// No description provided for @documentVisitsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Visits booked with you at this hospital show here.'**
  String get documentVisitsEmptyHint;

  /// No description provided for @documentVisitDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents of this visit'**
  String get documentVisitDocuments;

  /// No description provided for @documentNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents for this visit yet.'**
  String get documentNoDocuments;

  /// No description provided for @documentNotArrived.
  ///
  /// In en, this message translates to:
  /// **'Documents can be written once the patient has arrived.'**
  String get documentNotArrived;

  /// No description provided for @documentRestLine.
  ///
  /// In en, this message translates to:
  /// **'Rest from {from} to {to}'**
  String documentRestLine(Object from, Object to);

  /// No description provided for @documentUseForLeave.
  ///
  /// In en, this message translates to:
  /// **'Use for my leave'**
  String get documentUseForLeave;

  /// No description provided for @documentUseForLeaveHint.
  ///
  /// In en, this message translates to:
  /// **'Ask for sick leave where you work with this note attached. Your employer sees who issued it and the days, never its content.'**
  String get documentUseForLeaveHint;

  /// No description provided for @documentKindsSickLeave.
  ///
  /// In en, this message translates to:
  /// **'Sick leave'**
  String get documentKindsSickLeave;

  /// No description provided for @documentKindsMedicalReport.
  ///
  /// In en, this message translates to:
  /// **'Medical report'**
  String get documentKindsMedicalReport;

  /// No description provided for @documentKindsAttendanceCertificate.
  ///
  /// In en, this message translates to:
  /// **'Attendance certificate'**
  String get documentKindsAttendanceCertificate;

  /// No description provided for @documentKindsFitnessCertificate.
  ///
  /// In en, this message translates to:
  /// **'Fitness certificate'**
  String get documentKindsFitnessCertificate;

  /// No description provided for @documentKindsReferralNote.
  ///
  /// In en, this message translates to:
  /// **'Referral note'**
  String get documentKindsReferralNote;

  /// No description provided for @documentKindsGeneralLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get documentKindsGeneralLetter;

  /// No description provided for @familyTitle.
  ///
  /// In en, this message translates to:
  /// **'My family'**
  String get familyTitle;

  /// No description provided for @familySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Look after the care of your children, and say whom the hospital can call.'**
  String get familySubtitle;

  /// No description provided for @familyForPerson.
  ///
  /// In en, this message translates to:
  /// **'For: {name}'**
  String familyForPerson(Object name);

  /// No description provided for @familyMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get familyMe;

  /// No description provided for @familyWhoTitle.
  ///
  /// In en, this message translates to:
  /// **'Who are these pages for?'**
  String get familyWhoTitle;

  /// No description provided for @familyActingFor.
  ///
  /// In en, this message translates to:
  /// **'You are looking after {name}, {age}'**
  String familyActingFor(Object name, Object age);

  /// No description provided for @familyBackToMe.
  ///
  /// In en, this message translates to:
  /// **'Back to me'**
  String get familyBackToMe;

  /// No description provided for @familyCareOf.
  ///
  /// In en, this message translates to:
  /// **'Care of {name}'**
  String familyCareOf(Object name);

  /// No description provided for @familyChildrenTitle.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get familyChildrenTitle;

  /// No description provided for @familyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a child'**
  String get familyAdd;

  /// No description provided for @familyAddHospital.
  ///
  /// In en, this message translates to:
  /// **'Add a hospital'**
  String get familyAddHospital;

  /// No description provided for @familyOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get familyOpen;

  /// No description provided for @familyOpenNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get familyOpenNow;

  /// No description provided for @familyStop.
  ///
  /// In en, this message translates to:
  /// **'Stop looking after'**
  String get familyStop;

  /// No description provided for @familyWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get familyWithdraw;

  /// No description provided for @familyStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop looking after this child?'**
  String get familyStopTitle;

  /// No description provided for @familyStopMessage.
  ///
  /// In en, this message translates to:
  /// **'You will no longer see the care of {name} at {hospital}. To come back, the hospital has to check your papers again.'**
  String familyStopMessage(Object name, Object hospital);

  /// No description provided for @familyWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this request?'**
  String get familyWithdrawTitle;

  /// No description provided for @familyWithdrawMessage.
  ///
  /// In en, this message translates to:
  /// **'The hospital will no longer check your request for {name}.'**
  String familyWithdrawMessage(Object name);

  /// No description provided for @familyStopped.
  ///
  /// In en, this message translates to:
  /// **'Done. You can add the child again any time.'**
  String get familyStopped;

  /// No description provided for @familyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No children yet'**
  String get familyEmptyTitle;

  /// No description provided for @familyEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add a child to book and follow their care.'**
  String get familyEmptyHint;

  /// No description provided for @familyWaiting.
  ///
  /// In en, this message translates to:
  /// **'Bring your ID and the birth certificate or court paper to the reception of {hospital}.'**
  String familyWaiting(Object hospital);

  /// No description provided for @familyAskHospital.
  ///
  /// In en, this message translates to:
  /// **'Ask {hospital} if you have questions.'**
  String familyAskHospital(Object hospital);

  /// No description provided for @familyUntil.
  ///
  /// In en, this message translates to:
  /// **'You can look after this child until {day}.'**
  String familyUntil(Object day);

  /// No description provided for @familyAccessEnded.
  ///
  /// In en, this message translates to:
  /// **'You can no longer act for this child. These are your own pages.'**
  String get familyAccessEnded;

  /// No description provided for @familyNoHospitalHint.
  ///
  /// In en, this message translates to:
  /// **'Add a hospital for this child in My family.'**
  String get familyNoHospitalHint;

  /// No description provided for @familyAddLead.
  ///
  /// In en, this message translates to:
  /// **'The hospital checks your ID and the birth certificate or court paper before you see anything.'**
  String get familyAddLead;

  /// No description provided for @familyHospitalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a hospital for {name}'**
  String familyHospitalTitle(Object name);

  /// No description provided for @familyChildName.
  ///
  /// In en, this message translates to:
  /// **'Child\'s full name'**
  String get familyChildName;

  /// No description provided for @familyChildNameHint.
  ///
  /// In en, this message translates to:
  /// **'As on the birth certificate'**
  String get familyChildNameHint;

  /// No description provided for @familyBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get familyBirthDate;

  /// No description provided for @familyGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get familyGender;

  /// No description provided for @familyRelationship.
  ///
  /// In en, this message translates to:
  /// **'You are the'**
  String get familyRelationship;

  /// No description provided for @familyHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get familyHospital;

  /// No description provided for @familyHospitalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type to find a hospital'**
  String get familyHospitalPlaceholder;

  /// No description provided for @familySend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get familySend;

  /// No description provided for @familySent.
  ///
  /// In en, this message translates to:
  /// **'Sent. Bring your papers to the reception of {hospital}.'**
  String familySent(Object hospital);

  /// No description provided for @familyKinTitle.
  ///
  /// In en, this message translates to:
  /// **'Next of kin'**
  String get familyKinTitle;

  /// No description provided for @familyKinLeadMe.
  ///
  /// In en, this message translates to:
  /// **'Whom should the hospital call about you?'**
  String get familyKinLeadMe;

  /// No description provided for @familyKinLeadChild.
  ///
  /// In en, this message translates to:
  /// **'Whom should the hospital call about {name}?'**
  String familyKinLeadChild(Object name);

  /// No description provided for @familyKinName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get familyKinName;

  /// No description provided for @familyKinRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get familyKinRelationship;

  /// No description provided for @familyKinRelationshipHint.
  ///
  /// In en, this message translates to:
  /// **'For example brother or friend'**
  String get familyKinRelationshipHint;

  /// No description provided for @familyKinPhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get familyKinPhone;

  /// No description provided for @familyKinPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'With the country code, for example +97333123456'**
  String get familyKinPhoneHint;

  /// No description provided for @familyKinPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Start with + and the country code, digits only.'**
  String get familyKinPhoneInvalid;

  /// No description provided for @familySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get familySave;

  /// No description provided for @familySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get familySaved;

  /// No description provided for @familyBirthTitle.
  ///
  /// In en, this message translates to:
  /// **'When were you born?'**
  String get familyBirthTitle;

  /// No description provided for @familyBirthLead.
  ///
  /// In en, this message translates to:
  /// **'We need your birth date before you use CareTrack for your own care. It can be entered once; afterwards only your hospital can correct it.'**
  String get familyBirthLead;

  /// No description provided for @familyBirthChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose your birth date'**
  String get familyBirthChoose;

  /// No description provided for @familyBirthSave.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get familyBirthSave;

  /// No description provided for @familyBirthConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Is this your birth date?'**
  String get familyBirthConfirmTitle;

  /// No description provided for @familyBirthConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'You entered {day}. You cannot change it yourself afterwards.'**
  String familyBirthConfirmMessage(Object day);

  /// No description provided for @familyBirthConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, save it'**
  String get familyBirthConfirm;

  /// No description provided for @familyBirthChange.
  ///
  /// In en, this message translates to:
  /// **'No, change it'**
  String get familyBirthChange;

  /// No description provided for @familyUnderAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'A parent or guardian looks after your care here'**
  String get familyUnderAgeTitle;

  /// No description provided for @familyUnderAgeLead.
  ///
  /// In en, this message translates to:
  /// **'CareTrack is for people from {age} years. Your parent or guardian can add you in their own account and bring their papers to the hospital\'s reception.\n\nIs your birth date wrong? Ask the reception of your hospital to correct it.'**
  String familyUnderAgeLead(Object age);

  /// No description provided for @familyUnderAgeSignUp.
  ///
  /// In en, this message translates to:
  /// **'You are too young for your own account, and nothing was saved. Your parent or guardian can add you in their own account and bring their papers to the hospital\'s reception.'**
  String get familyUnderAgeSignUp;

  /// No description provided for @filePicture.
  ///
  /// In en, this message translates to:
  /// **'Picture {number} of {count}'**
  String filePicture(Object number, Object count);

  /// No description provided for @fileLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the picture'**
  String get fileLoading;

  /// No description provided for @fileBroken.
  ///
  /// In en, this message translates to:
  /// **'This picture cannot be shown.'**
  String get fileBroken;

  /// No description provided for @fileSavePdf.
  ///
  /// In en, this message translates to:
  /// **'Save PDF'**
  String get fileSavePdf;

  /// No description provided for @fileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get fileSave;

  /// No description provided for @fileSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved.'**
  String get fileSaved;

  /// No description provided for @guardianChild.
  ///
  /// In en, this message translates to:
  /// **'Child, {age}'**
  String guardianChild(Object age);

  /// No description provided for @guardianContacts.
  ///
  /// In en, this message translates to:
  /// **'Whom to call'**
  String get guardianContacts;

  /// No description provided for @guardianNoGuardians.
  ///
  /// In en, this message translates to:
  /// **'No guardian is confirmed at this hospital.'**
  String get guardianNoGuardians;

  /// No description provided for @guardianNextOfKin.
  ///
  /// In en, this message translates to:
  /// **'Next of kin'**
  String get guardianNextOfKin;

  /// No description provided for @guardianNoNextOfKin.
  ///
  /// In en, this message translates to:
  /// **'No next of kin was named.'**
  String get guardianNoNextOfKin;

  /// No description provided for @guardianNoPhone.
  ///
  /// In en, this message translates to:
  /// **'no phone number'**
  String get guardianNoPhone;

  /// No description provided for @guardianHide.
  ///
  /// In en, this message translates to:
  /// **'Hide from guardians'**
  String get guardianHide;

  /// No description provided for @guardianHideTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide this visit from the guardians?'**
  String get guardianHideTitle;

  /// No description provided for @guardianHideMessage.
  ///
  /// In en, this message translates to:
  /// **'They still see that there was an appointment, but not its summary, results, prescriptions or documents, and get no news about it. Allergies always stay visible, for the child’s safety. Only the care team sees the reason.'**
  String get guardianHideMessage;

  /// No description provided for @guardianHideReason.
  ///
  /// In en, this message translates to:
  /// **'Reason, for the care team only'**
  String get guardianHideReason;

  /// No description provided for @guardianHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden from the guardians: {reason}'**
  String guardianHidden(Object reason);

  /// No description provided for @guardianHiddenDone.
  ///
  /// In en, this message translates to:
  /// **'The guardians no longer see what was written in this visit.'**
  String get guardianHiddenDone;

  /// No description provided for @guardianShow.
  ///
  /// In en, this message translates to:
  /// **'Show to guardians'**
  String get guardianShow;

  /// No description provided for @guardianShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Show this visit to the guardians?'**
  String get guardianShowTitle;

  /// No description provided for @guardianShowMessage.
  ///
  /// In en, this message translates to:
  /// **'They will see the visit and everything that belongs to it.'**
  String get guardianShowMessage;

  /// No description provided for @guardianShown.
  ///
  /// In en, this message translates to:
  /// **'The guardians see this visit again.'**
  String get guardianShown;

  /// No description provided for @guardianWebsiteOnly.
  ///
  /// In en, this message translates to:
  /// **'Open the CareTrack website to check this request.'**
  String get guardianWebsiteOnly;

  /// No description provided for @historySection.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historySection;

  /// No description provided for @historyOpen.
  ///
  /// In en, this message translates to:
  /// **'Open history'**
  String get historyOpen;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No history recorded yet'**
  String get historyEmpty;

  /// No description provided for @historyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to history'**
  String get historyAdd;

  /// No description provided for @historyAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to the history.'**
  String get historyAdded;

  /// No description provided for @historyKind.
  ///
  /// In en, this message translates to:
  /// **'Whose history?'**
  String get historyKind;

  /// No description provided for @historyCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get historyCondition;

  /// No description provided for @historyDescription.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get historyDescription;

  /// No description provided for @historyStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get historyStatus;

  /// No description provided for @historyOnset.
  ///
  /// In en, this message translates to:
  /// **'Since (optional)'**
  String get historyOnset;

  /// No description provided for @historyNoOnset.
  ///
  /// In en, this message translates to:
  /// **'Not known'**
  String get historyNoOnset;

  /// No description provided for @historyRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get historyRelative;

  /// No description provided for @historySince.
  ///
  /// In en, this message translates to:
  /// **'Since {day}'**
  String historySince(Object day);

  /// No description provided for @historyRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded {day}'**
  String historyRecorded(Object day);

  /// No description provided for @historyReported.
  ///
  /// In en, this message translates to:
  /// **'Reported {day}'**
  String historyReported(Object day);

  /// No description provided for @historyKindsMedical.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get historyKindsMedical;

  /// No description provided for @historyKindsFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get historyKindsFamily;

  /// No description provided for @historyHeadingsMedical.
  ///
  /// In en, this message translates to:
  /// **'Medical history'**
  String get historyHeadingsMedical;

  /// No description provided for @historyHeadingsFamily.
  ///
  /// In en, this message translates to:
  /// **'Family history'**
  String get historyHeadingsFamily;

  /// No description provided for @historyRelativesParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get historyRelativesParent;

  /// No description provided for @historyRelativesSibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get historyRelativesSibling;

  /// No description provided for @historyRelativesChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get historyRelativesChild;

  /// No description provided for @historyRelativesGrandparent.
  ///
  /// In en, this message translates to:
  /// **'Grandparent'**
  String get historyRelativesGrandparent;

  /// No description provided for @historyRelativesOther.
  ///
  /// In en, this message translates to:
  /// **'Other relative'**
  String get historyRelativesOther;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get homeGreeting;

  /// No description provided for @homeGreeting2.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeGreeting2(Object name);

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here is where things stand today.'**
  String get homeSubtitle;

  /// No description provided for @homeOpenRequests.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get homeOpenRequests;

  /// No description provided for @homeUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get homeUpcoming;

  /// No description provided for @homeCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get homeCompleted;

  /// No description provided for @homeNextVisit.
  ///
  /// In en, this message translates to:
  /// **'Next visit'**
  String get homeNextVisit;

  /// No description provided for @homeNoNextVisit.
  ///
  /// In en, this message translates to:
  /// **'No visit booked'**
  String get homeNoNextVisit;

  /// No description provided for @homeNoNextVisitHint.
  ///
  /// In en, this message translates to:
  /// **'Request a time with a doctor and it will appear here once confirmed.'**
  String get homeNoNextVisitHint;

  /// No description provided for @homeJourney.
  ///
  /// In en, this message translates to:
  /// **'Visit journey'**
  String get homeJourney;

  /// No description provided for @hospitalNearTitle.
  ///
  /// In en, this message translates to:
  /// **'Hospitals near you'**
  String get hospitalNearTitle;

  /// No description provided for @hospitalNearSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hospitals and clinics in your city first, then those serving it. See who is open now before you go.'**
  String get hospitalNearSubtitle;

  /// No description provided for @hospitalFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get hospitalFilterLabel;

  /// No description provided for @hospitalAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get hospitalAll;

  /// No description provided for @hospitalClosesAt.
  ///
  /// In en, this message translates to:
  /// **'Closes at {time}'**
  String hospitalClosesAt(Object time);

  /// No description provided for @hospitalOpensAt.
  ///
  /// In en, this message translates to:
  /// **'Opens {when}'**
  String hospitalOpensAt(Object when);

  /// No description provided for @hospitalToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get hospitalToday;

  /// No description provided for @hospitalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No hospital matches'**
  String get hospitalEmptyTitle;

  /// No description provided for @hospitalEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try another filter, or ask your hospital to record where you live.'**
  String get hospitalEmptyHint;

  /// No description provided for @hospitalFindTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a hospital'**
  String get hospitalFindTitle;

  /// No description provided for @hospitalFindSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a country and a city to see the hospitals and clinics there, whether they are open now, and whether a visit is free.'**
  String get hospitalFindSubtitle;

  /// No description provided for @hospitalCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get hospitalCountry;

  /// No description provided for @hospitalAnyCountry.
  ///
  /// In en, this message translates to:
  /// **'Any country'**
  String get hospitalAnyCountry;

  /// No description provided for @hospitalCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get hospitalCity;

  /// No description provided for @hospitalAnyCity.
  ///
  /// In en, this message translates to:
  /// **'Any city in this country'**
  String get hospitalAnyCity;

  /// No description provided for @hospitalTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Public or private'**
  String get hospitalTypeLabel;

  /// No description provided for @hospitalPublicAndPrivate.
  ///
  /// In en, this message translates to:
  /// **'Public and private'**
  String get hospitalPublicAndPrivate;

  /// No description provided for @hospitalFindEmpty.
  ///
  /// In en, this message translates to:
  /// **'No hospital matches these filters.'**
  String get hospitalFindEmpty;

  /// No description provided for @hospitalFindEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try another city or turn off a filter.'**
  String get hospitalFindEmptyHint;

  /// No description provided for @hospitalSignInToBook.
  ///
  /// In en, this message translates to:
  /// **'Sign in to book a visit'**
  String get hospitalSignInToBook;

  /// No description provided for @leaveNav.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leaveNav;

  /// No description provided for @leaveNavRequests.
  ///
  /// In en, this message translates to:
  /// **'Leave requests'**
  String get leaveNavRequests;

  /// No description provided for @leaveTitle.
  ///
  /// In en, this message translates to:
  /// **'My leave'**
  String get leaveTitle;

  /// No description provided for @leaveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your leave this year, and asking for more. Your manager or HR decides.'**
  String get leaveSubtitle;

  /// No description provided for @leaveNotEmployed.
  ///
  /// In en, this message translates to:
  /// **'Leave is for people employed in this organization.'**
  String get leaveNotEmployed;

  /// No description provided for @leaveNoTypes.
  ///
  /// In en, this message translates to:
  /// **'Your organization has no leave types yet. HR adds them.'**
  String get leaveNoTypes;

  /// No description provided for @leaveAllowed.
  ///
  /// In en, this message translates to:
  /// **'{days} days a year'**
  String leaveAllowed(Object days);

  /// No description provided for @leaveNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get leaveNoLimit;

  /// No description provided for @leaveTaken.
  ///
  /// In en, this message translates to:
  /// **'{days} taken'**
  String leaveTaken(Object days);

  /// No description provided for @leaveWaiting.
  ///
  /// In en, this message translates to:
  /// **'{days} waiting'**
  String leaveWaiting(Object days);

  /// No description provided for @leaveLeft.
  ///
  /// In en, this message translates to:
  /// **'{days} left'**
  String leaveLeft(Object days);

  /// No description provided for @leavePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get leavePaid;

  /// No description provided for @leaveUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get leaveUnpaid;

  /// No description provided for @leaveAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for leave'**
  String get leaveAskTitle;

  /// No description provided for @leaveType.
  ///
  /// In en, this message translates to:
  /// **'Leave type'**
  String get leaveType;

  /// No description provided for @leaveStart.
  ///
  /// In en, this message translates to:
  /// **'First day'**
  String get leaveStart;

  /// No description provided for @leaveEnd.
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get leaveEnd;

  /// No description provided for @leaveReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get leaveReason;

  /// No description provided for @leaveChooseDay.
  ///
  /// In en, this message translates to:
  /// **'Choose a day'**
  String get leaveChooseDay;

  /// No description provided for @leaveDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String leaveDays(int days);

  /// No description provided for @leaveTooLong.
  ///
  /// In en, this message translates to:
  /// **'At most 90 days at a time.'**
  String get leaveTooLong;

  /// No description provided for @leaveOneYear.
  ///
  /// In en, this message translates to:
  /// **'Keep the first and last day in the same year.'**
  String get leaveOneYear;

  /// No description provided for @leaveNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Only {left} days of this leave left this year.'**
  String leaveNotEnough(Object left);

  /// No description provided for @leaveAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask for leave'**
  String get leaveAsk;

  /// No description provided for @leaveAsked.
  ///
  /// In en, this message translates to:
  /// **'Your request was sent to your manager.'**
  String get leaveAsked;

  /// No description provided for @leaveSickNoteAttached.
  ///
  /// In en, this message translates to:
  /// **'Sick note from {hospital}, by {doctor}'**
  String leaveSickNoteAttached(Object hospital, Object doctor);

  /// No description provided for @leaveSickNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Your employer sees who issued it and the days, never its content.'**
  String get leaveSickNoteHint;

  /// No description provided for @leaveRemoveSickNote.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get leaveRemoveSickNote;

  /// No description provided for @leaveMineTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get leaveMineTitle;

  /// No description provided for @leaveNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No leave asked for this year.'**
  String get leaveNoRequests;

  /// No description provided for @leaveToDecideTitle.
  ///
  /// In en, this message translates to:
  /// **'To decide'**
  String get leaveToDecideTitle;

  /// No description provided for @leaveToDecideLead.
  ///
  /// In en, this message translates to:
  /// **'Requests from the people who report to you.'**
  String get leaveToDecideLead;

  /// No description provided for @leaveApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get leaveApprove;

  /// No description provided for @leaveReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get leaveReject;

  /// No description provided for @leaveCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get leaveCancel;

  /// No description provided for @leaveApproved.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s leave approved.'**
  String leaveApproved(Object name);

  /// No description provided for @leaveRejected.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s leave rejected.'**
  String leaveRejected(Object name);

  /// No description provided for @leaveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Leave cancelled.'**
  String get leaveCancelled;

  /// No description provided for @leaveRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this leave?'**
  String get leaveRejectTitle;

  /// No description provided for @leaveRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} asked for {days}. Say why it is rejected.'**
  String leaveRejectMessage(Object name, Object days);

  /// No description provided for @leaveRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Why'**
  String get leaveRejectReason;

  /// No description provided for @leaveCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this leave?'**
  String get leaveCancelTitle;

  /// No description provided for @leaveCancelMessage.
  ///
  /// In en, this message translates to:
  /// **'The {days} go back to the balance.'**
  String leaveCancelMessage(Object days);

  /// No description provided for @leaveDecidedBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String leaveDecidedBy(Object name);

  /// No description provided for @leaveSickNote.
  ///
  /// In en, this message translates to:
  /// **'Sick note: {hospital} · {doctor}'**
  String leaveSickNote(Object hospital, Object doctor);

  /// No description provided for @leaveRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave requests'**
  String get leaveRequestsTitle;

  /// No description provided for @leaveRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everyone\'s leave in the organization. Approve or reject what is waiting.'**
  String get leaveRequestsSubtitle;

  /// No description provided for @leaveStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get leaveStatus;

  /// No description provided for @leaveAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get leaveAll;

  /// No description provided for @leaveRequestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No leave requests here'**
  String get leaveRequestsEmpty;

  /// No description provided for @leaveRequestsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try another status.'**
  String get leaveRequestsEmptyHint;

  /// No description provided for @licenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Professional licence'**
  String get licenceTitle;

  /// No description provided for @licenceNone.
  ///
  /// In en, this message translates to:
  /// **'No licence entered yet.'**
  String get licenceNone;

  /// No description provided for @licenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Licence number'**
  String get licenceNumber;

  /// No description provided for @licenceIssuedOn.
  ///
  /// In en, this message translates to:
  /// **'Issued on'**
  String get licenceIssuedOn;

  /// No description provided for @licenceExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get licenceExpiresOn;

  /// No description provided for @licenceMayPrescribe.
  ///
  /// In en, this message translates to:
  /// **'May prescribe semi-controlled medicines'**
  String get licenceMayPrescribe;

  /// No description provided for @licenceMayNotPrescribe.
  ///
  /// In en, this message translates to:
  /// **'May not prescribe semi-controlled medicines'**
  String get licenceMayNotPrescribe;

  /// No description provided for @licenceAskHr.
  ///
  /// In en, this message translates to:
  /// **'HR enters and renews it.'**
  String get licenceAskHr;

  /// No description provided for @licenceWebsiteOnly.
  ///
  /// In en, this message translates to:
  /// **'Open the CareTrack website to see the licences.'**
  String get licenceWebsiteOnly;

  /// No description provided for @myVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get myVisitTitle;

  /// No description provided for @myVisitOpen.
  ///
  /// In en, this message translates to:
  /// **'See this visit'**
  String get myVisitOpen;

  /// No description provided for @myVisitInProgress.
  ///
  /// In en, this message translates to:
  /// **'This visit is in progress. The summary appears here when it ends.'**
  String get myVisitInProgress;

  /// No description provided for @myVisitNotStarted.
  ///
  /// In en, this message translates to:
  /// **'This visit has not started yet.'**
  String get myVisitNotStarted;

  /// No description provided for @myVisitDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get myVisitDoctor;

  /// No description provided for @myVisitHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get myVisitHospital;

  /// No description provided for @myVisitRoom.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get myVisitRoom;

  /// No description provided for @myVisitTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get myVisitTime;

  /// No description provided for @myVisitSummary.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s summary'**
  String get myVisitSummary;

  /// No description provided for @myVisitTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get myVisitTreatments;

  /// No description provided for @myVisitNoTreatments.
  ///
  /// In en, this message translates to:
  /// **'No treatments were recorded'**
  String get myVisitNoTreatments;

  /// No description provided for @myVisitOpenDocuments.
  ///
  /// In en, this message translates to:
  /// **'Open documents'**
  String get myVisitOpenDocuments;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationTitle;

  /// No description provided for @notificationEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing new'**
  String get notificationEmpty;

  /// No description provided for @notificationEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Updates about your bookings, visits and requests appear here.'**
  String get notificationEmptyHint;

  /// No description provided for @notificationMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notificationMarkAllRead;

  /// No description provided for @notificationOpenInbox.
  ///
  /// In en, this message translates to:
  /// **'Open notifications'**
  String get notificationOpenInbox;

  /// No description provided for @notificationUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationUnread;

  /// No description provided for @notificationStillSending.
  ///
  /// In en, this message translates to:
  /// **'Something is still being saved. Open this from your notifications when it is done.'**
  String get notificationStillSending;

  /// No description provided for @notificationPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationPreferencesTitle;

  /// No description provided for @notificationPreferencesHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how each kind of news reaches you. Your inbox always keeps a copy.'**
  String get notificationPreferencesHint;

  /// No description provided for @notificationPreferencesProviderNote.
  ///
  /// In en, this message translates to:
  /// **'In the app works now. Push works for visit reminders, which the mobile app shows as alerts of the phone. Other push choices and email are saved for when they are connected.'**
  String get notificationPreferencesProviderNote;

  /// No description provided for @notificationInApp.
  ///
  /// In en, this message translates to:
  /// **'In the app'**
  String get notificationInApp;

  /// No description provided for @notificationPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get notificationPush;

  /// No description provided for @notificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get notificationEmail;

  /// No description provided for @notificationQuietHoursOn.
  ///
  /// In en, this message translates to:
  /// **'Use quiet hours'**
  String get notificationQuietHoursOn;

  /// No description provided for @notificationQuietHoursHint.
  ///
  /// In en, this message translates to:
  /// **'During quiet hours nothing pops up; your inbox still fills. Times follow the hospital clock.'**
  String get notificationQuietHoursHint;

  /// No description provided for @notificationQuietStart.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get notificationQuietStart;

  /// No description provided for @notificationQuietEnd.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get notificationQuietEnd;

  /// No description provided for @notificationPreferencesSave.
  ///
  /// In en, this message translates to:
  /// **'Save notification settings'**
  String get notificationPreferencesSave;

  /// No description provided for @notificationPreferencesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notification settings saved.'**
  String get notificationPreferencesSaved;

  /// No description provided for @notificationTypeLabelsBookingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Booking confirmed'**
  String get notificationTypeLabelsBookingConfirmed;

  /// No description provided for @notificationTypeLabelsBookingRejected.
  ///
  /// In en, this message translates to:
  /// **'Booking declined'**
  String get notificationTypeLabelsBookingRejected;

  /// No description provided for @notificationTypeLabelsAppointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled'**
  String get notificationTypeLabelsAppointmentCancelled;

  /// No description provided for @notificationTypeLabelsVisitCancelled.
  ///
  /// In en, this message translates to:
  /// **'Visit cancelled by the hospital'**
  String get notificationTypeLabelsVisitCancelled;

  /// No description provided for @notificationTypeLabelsVisitCancelledAsAsked.
  ///
  /// In en, this message translates to:
  /// **'Visit cancelled as you asked'**
  String get notificationTypeLabelsVisitCancelledAsAsked;

  /// No description provided for @notificationTypeLabelsPrescriptionReady.
  ///
  /// In en, this message translates to:
  /// **'New prescription'**
  String get notificationTypeLabelsPrescriptionReady;

  /// No description provided for @notificationTypeLabelsPrescriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Prescription cancelled'**
  String get notificationTypeLabelsPrescriptionCancelled;

  /// No description provided for @notificationTypeLabelsPaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded'**
  String get notificationTypeLabelsPaymentRecorded;

  /// No description provided for @notificationTypeLabelsRefundRecorded.
  ///
  /// In en, this message translates to:
  /// **'Refund recorded'**
  String get notificationTypeLabelsRefundRecorded;

  /// No description provided for @notificationTypeLabelsLeaveApproved.
  ///
  /// In en, this message translates to:
  /// **'Leave approved'**
  String get notificationTypeLabelsLeaveApproved;

  /// No description provided for @notificationTypeLabelsLeaveRejected.
  ///
  /// In en, this message translates to:
  /// **'Leave declined'**
  String get notificationTypeLabelsLeaveRejected;

  /// No description provided for @notificationTypeLabelsStaffRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'HR request approved'**
  String get notificationTypeLabelsStaffRequestApproved;

  /// No description provided for @notificationTypeLabelsStaffRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'HR request declined'**
  String get notificationTypeLabelsStaffRequestRejected;

  /// No description provided for @notificationTypeLabelsPayslipApproved.
  ///
  /// In en, this message translates to:
  /// **'Payslip approved'**
  String get notificationTypeLabelsPayslipApproved;

  /// No description provided for @notificationTypeLabelsChatMessage.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get notificationTypeLabelsChatMessage;

  /// No description provided for @notificationTypeLabelsTestResultSent.
  ///
  /// In en, this message translates to:
  /// **'Test result to review'**
  String get notificationTypeLabelsTestResultSent;

  /// No description provided for @notificationTypeLabelsTestResultUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent test result'**
  String get notificationTypeLabelsTestResultUrgent;

  /// No description provided for @notificationTypeLabelsTestStopped.
  ///
  /// In en, this message translates to:
  /// **'Test could not be done'**
  String get notificationTypeLabelsTestStopped;

  /// No description provided for @notificationTypeLabelsTestResultReviewed.
  ///
  /// In en, this message translates to:
  /// **'Your result is ready'**
  String get notificationTypeLabelsTestResultReviewed;

  /// No description provided for @notificationTypeLabelsTakeoverAsked.
  ///
  /// In en, this message translates to:
  /// **'Asked to take over a visit'**
  String get notificationTypeLabelsTakeoverAsked;

  /// No description provided for @notificationTypeLabelsTakeoverAccepted.
  ///
  /// In en, this message translates to:
  /// **'Visit taken over'**
  String get notificationTypeLabelsTakeoverAccepted;

  /// No description provided for @notificationTypeLabelsTakeoverDeclined.
  ///
  /// In en, this message translates to:
  /// **'Takeover declined'**
  String get notificationTypeLabelsTakeoverDeclined;

  /// No description provided for @notificationTypeLabelsPrivacyRequestReceived.
  ///
  /// In en, this message translates to:
  /// **'New privacy request'**
  String get notificationTypeLabelsPrivacyRequestReceived;

  /// No description provided for @notificationTypeLabelsPrivacyRequestDue.
  ///
  /// In en, this message translates to:
  /// **'Privacy request due soon'**
  String get notificationTypeLabelsPrivacyRequestDue;

  /// No description provided for @notificationTypeLabelsPrivacyRequestAnswered.
  ///
  /// In en, this message translates to:
  /// **'Privacy request answered'**
  String get notificationTypeLabelsPrivacyRequestAnswered;

  /// No description provided for @notificationTypeLabelsGuardianshipAsked.
  ///
  /// In en, this message translates to:
  /// **'New request for a child'**
  String get notificationTypeLabelsGuardianshipAsked;

  /// No description provided for @notificationTypeLabelsGuardianshipDecided.
  ///
  /// In en, this message translates to:
  /// **'Request for a child answered'**
  String get notificationTypeLabelsGuardianshipDecided;

  /// No description provided for @notificationTypeLabelsGuardianshipEnded.
  ///
  /// In en, this message translates to:
  /// **'Access to a child\'s care ended'**
  String get notificationTypeLabelsGuardianshipEnded;

  /// No description provided for @notificationTypeLabelsChildGrowsUp.
  ///
  /// In en, this message translates to:
  /// **'A child is growing up'**
  String get notificationTypeLabelsChildGrowsUp;

  /// No description provided for @notificationTypeLabelsLicenceExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Your licence ends soon'**
  String get notificationTypeLabelsLicenceExpiresSoon;

  /// No description provided for @notificationTypeLabelsLicenceExpired.
  ///
  /// In en, this message translates to:
  /// **'Your licence ended'**
  String get notificationTypeLabelsLicenceExpired;

  /// No description provided for @notificationTypeLabelsStaffLicenceExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Somebody\'s licence ends soon'**
  String get notificationTypeLabelsStaffLicenceExpiresSoon;

  /// No description provided for @notificationTypeLabelsStaffLicenceExpired.
  ///
  /// In en, this message translates to:
  /// **'Somebody\'s licence ended'**
  String get notificationTypeLabelsStaffLicenceExpired;

  /// No description provided for @notificationActionLabelsAppointment.
  ///
  /// In en, this message translates to:
  /// **'View appointment'**
  String get notificationActionLabelsAppointment;

  /// No description provided for @notificationActionLabelsBooking.
  ///
  /// In en, this message translates to:
  /// **'View booking'**
  String get notificationActionLabelsBooking;

  /// No description provided for @notificationActionLabelsPrescription.
  ///
  /// In en, this message translates to:
  /// **'View prescription'**
  String get notificationActionLabelsPrescription;

  /// No description provided for @notificationActionLabelsTestOrder.
  ///
  /// In en, this message translates to:
  /// **'View test'**
  String get notificationActionLabelsTestOrder;

  /// No description provided for @notificationActionLabelsTestResult.
  ///
  /// In en, this message translates to:
  /// **'View result'**
  String get notificationActionLabelsTestResult;

  /// No description provided for @notificationActionLabelsVisit.
  ///
  /// In en, this message translates to:
  /// **'Open visit'**
  String get notificationActionLabelsVisit;

  /// No description provided for @notificationActionLabelsPayment.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get notificationActionLabelsPayment;

  /// No description provided for @notificationActionLabelsRefund.
  ///
  /// In en, this message translates to:
  /// **'View payments'**
  String get notificationActionLabelsRefund;

  /// No description provided for @notificationActionLabelsLeaveRequest.
  ///
  /// In en, this message translates to:
  /// **'View leave'**
  String get notificationActionLabelsLeaveRequest;

  /// No description provided for @notificationActionLabelsStaffRequest.
  ///
  /// In en, this message translates to:
  /// **'View request'**
  String get notificationActionLabelsStaffRequest;

  /// No description provided for @notificationActionLabelsPayslips.
  ///
  /// In en, this message translates to:
  /// **'View payslips'**
  String get notificationActionLabelsPayslips;

  /// No description provided for @notificationActionLabelsMyData.
  ///
  /// In en, this message translates to:
  /// **'Open My data'**
  String get notificationActionLabelsMyData;

  /// No description provided for @notificationActionLabelsMyFamily.
  ///
  /// In en, this message translates to:
  /// **'Open My family'**
  String get notificationActionLabelsMyFamily;

  /// No description provided for @notificationActionLabelsMyLicence.
  ///
  /// In en, this message translates to:
  /// **'View licence'**
  String get notificationActionLabelsMyLicence;

  /// No description provided for @notificationActionLabelsChatConversation.
  ///
  /// In en, this message translates to:
  /// **'Open conversation'**
  String get notificationActionLabelsChatConversation;

  /// No description provided for @payslipNav.
  ///
  /// In en, this message translates to:
  /// **'Payslips'**
  String get payslipNav;

  /// No description provided for @payslipTitle.
  ///
  /// In en, this message translates to:
  /// **'My payslips'**
  String get payslipTitle;

  /// No description provided for @payslipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your pay each month, once HR approves it.'**
  String get payslipSubtitle;

  /// No description provided for @payslipEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No payslips yet'**
  String get payslipEmptyTitle;

  /// No description provided for @payslipEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'They appear here after HR approves a month\'s payroll.'**
  String get payslipEmptyHint;

  /// No description provided for @payslipNet.
  ///
  /// In en, this message translates to:
  /// **'Net pay'**
  String get payslipNet;

  /// No description provided for @payslipBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get payslipBasic;

  /// No description provided for @payslipAllowances.
  ///
  /// In en, this message translates to:
  /// **'Allowances'**
  String get payslipAllowances;

  /// No description provided for @payslipDeductions.
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get payslipDeductions;

  /// No description provided for @payslipAdjustments.
  ///
  /// In en, this message translates to:
  /// **'Adjustments'**
  String get payslipAdjustments;

  /// No description provided for @payslipLines.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get payslipLines;

  /// No description provided for @payslipDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String payslipDays(int days);

  /// No description provided for @payslipUnpaidLeave.
  ///
  /// In en, this message translates to:
  /// **'Unpaid leave: {days}'**
  String payslipUnpaidLeave(Object days);

  /// No description provided for @payslipAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent: {days}'**
  String payslipAbsent(Object days);

  /// No description provided for @pickerDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pickerDone;

  /// No description provided for @pickerCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get pickerCancel;

  /// No description provided for @pickerPreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get pickerPreviousMonth;

  /// No description provided for @pickerNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get pickerNextMonth;

  /// No description provided for @pickerPickerStyle.
  ///
  /// In en, this message translates to:
  /// **'Picker style'**
  String get pickerPickerStyle;

  /// No description provided for @pickerPickerStyleHint.
  ///
  /// In en, this message translates to:
  /// **'How date and time pickers look for you, on every device you sign in on.'**
  String get pickerPickerStyleHint;

  /// No description provided for @pickerSaved.
  ///
  /// In en, this message translates to:
  /// **'Picker style saved.'**
  String get pickerSaved;

  /// No description provided for @pickerDeviceDefault.
  ///
  /// In en, this message translates to:
  /// **'Device default'**
  String get pickerDeviceDefault;

  /// No description provided for @pickerDeviceDefaultHint.
  ///
  /// In en, this message translates to:
  /// **'Follow this phone'**
  String get pickerDeviceDefaultHint;

  /// No description provided for @pickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Android'**
  String get pickerLabel;

  /// No description provided for @pickerLabel2.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get pickerLabel2;

  /// No description provided for @pickerHint.
  ///
  /// In en, this message translates to:
  /// **'Scrolling wheels'**
  String get pickerHint;

  /// No description provided for @pickerHint2.
  ///
  /// In en, this message translates to:
  /// **'Material calendar and clock'**
  String get pickerHint2;

  /// No description provided for @pickerHint3.
  ///
  /// In en, this message translates to:
  /// **'CareTrack\'s animated calendar'**
  String get pickerHint3;

  /// No description provided for @prescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get prescriptionTitle;

  /// No description provided for @prescriptionOne.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get prescriptionOne;

  /// No description provided for @prescriptionVisitNotFinished.
  ///
  /// In en, this message translates to:
  /// **'You can prescribe once the visit is finished.'**
  String get prescriptionVisitNotFinished;

  /// No description provided for @prescriptionNothingPrescribed.
  ///
  /// In en, this message translates to:
  /// **'Nothing prescribed yet'**
  String get prescriptionNothingPrescribed;

  /// No description provided for @prescriptionPrescribe.
  ///
  /// In en, this message translates to:
  /// **'Prescribe'**
  String get prescriptionPrescribe;

  /// No description provided for @prescriptionMedicineNumber.
  ///
  /// In en, this message translates to:
  /// **'Medicine {number}'**
  String prescriptionMedicineNumber(Object number);

  /// No description provided for @prescriptionMedicine.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get prescriptionMedicine;

  /// No description provided for @prescriptionChooseMedicine.
  ///
  /// In en, this message translates to:
  /// **'Choose a medicine'**
  String get prescriptionChooseMedicine;

  /// No description provided for @prescriptionAlreadyOnList.
  ///
  /// In en, this message translates to:
  /// **'This medicine is already on the prescription.'**
  String get prescriptionAlreadyOnList;

  /// No description provided for @prescriptionDose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get prescriptionDose;

  /// No description provided for @prescriptionRoute.
  ///
  /// In en, this message translates to:
  /// **'How to take it'**
  String get prescriptionRoute;

  /// No description provided for @prescriptionFrequency.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get prescriptionFrequency;

  /// No description provided for @prescriptionDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get prescriptionDays;

  /// No description provided for @prescriptionDaysRule.
  ///
  /// In en, this message translates to:
  /// **'From 1 to {maxDays}'**
  String prescriptionDaysRule(Object maxDays);

  /// No description provided for @prescriptionAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get prescriptionAmount;

  /// No description provided for @prescriptionAmountRule.
  ///
  /// In en, this message translates to:
  /// **'More than 0, up to 3 decimals'**
  String get prescriptionAmountRule;

  /// No description provided for @prescriptionAddMedicine.
  ///
  /// In en, this message translates to:
  /// **'Add medicine'**
  String get prescriptionAddMedicine;

  /// No description provided for @prescriptionRemoveMedicine.
  ///
  /// In en, this message translates to:
  /// **'Remove this medicine'**
  String get prescriptionRemoveMedicine;

  /// No description provided for @prescriptionCheckList.
  ///
  /// In en, this message translates to:
  /// **'Check the list'**
  String get prescriptionCheckList;

  /// No description provided for @prescriptionConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Check and confirm'**
  String get prescriptionConfirmTitle;

  /// No description provided for @prescriptionConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'The patient is notified when you prescribe.'**
  String get prescriptionConfirmHint;

  /// No description provided for @prescriptionChange.
  ///
  /// In en, this message translates to:
  /// **'Change the list'**
  String get prescriptionChange;

  /// No description provided for @prescriptionPrescribed.
  ///
  /// In en, this message translates to:
  /// **'Prescription saved. The patient was notified.'**
  String get prescriptionPrescribed;

  /// No description provided for @prescriptionPrescribedWithPaper.
  ///
  /// In en, this message translates to:
  /// **'Prescription saved. The patient was notified. Print the page to sign from the CareTrack website.'**
  String get prescriptionPrescribedWithPaper;

  /// No description provided for @prescriptionPrintOnWebsite.
  ///
  /// In en, this message translates to:
  /// **'Print the page to sign from the CareTrack website.'**
  String get prescriptionPrintOnWebsite;

  /// No description provided for @prescriptionSemiControlledNote.
  ///
  /// In en, this message translates to:
  /// **'Given for at most one month at a time. The patient needs their ID card and the signed paper.'**
  String get prescriptionSemiControlledNote;

  /// No description provided for @prescriptionBirthDateNeeded.
  ///
  /// In en, this message translates to:
  /// **'A semi-controlled medicine needs the date of birth. Ask the reception to add it.'**
  String get prescriptionBirthDateNeeded;

  /// No description provided for @prescriptionControlledRefused.
  ///
  /// In en, this message translates to:
  /// **'Prescribe this medicine on the Ministry of Health\'s own form.'**
  String get prescriptionControlledRefused;

  /// No description provided for @prescriptionAlreadySaved.
  ///
  /// In en, this message translates to:
  /// **'This was already saved. Check the list.'**
  String get prescriptionAlreadySaved;

  /// No description provided for @prescriptionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel prescription'**
  String get prescriptionCancel;

  /// No description provided for @prescriptionCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this prescription'**
  String get prescriptionCancelTitle;

  /// No description provided for @prescriptionCancelHint.
  ///
  /// In en, this message translates to:
  /// **'The patient is told not to collect it. This cannot be undone.'**
  String get prescriptionCancelHint;

  /// No description provided for @prescriptionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get prescriptionReason;

  /// No description provided for @prescriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Prescription cancelled.'**
  String get prescriptionCancelled;

  /// No description provided for @prescriptionCancelReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String prescriptionCancelReason(Object reason);

  /// No description provided for @prescriptionMySubtitle.
  ///
  /// In en, this message translates to:
  /// **'What was prescribed, how to take it and what is left to collect.'**
  String get prescriptionMySubtitle;

  /// No description provided for @prescriptionNoPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'No prescriptions yet'**
  String get prescriptionNoPrescriptions;

  /// No description provided for @prescriptionOpenMine.
  ///
  /// In en, this message translates to:
  /// **'Open prescriptions'**
  String get prescriptionOpenMine;

  /// No description provided for @prescriptionDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get prescriptionDoctor;

  /// No description provided for @prescriptionHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get prescriptionHospital;

  /// No description provided for @prescriptionDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get prescriptionDate;

  /// No description provided for @prescriptionMedicines.
  ///
  /// In en, this message translates to:
  /// **'Medicines'**
  String get prescriptionMedicines;

  /// No description provided for @prescriptionDuration.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{For 1 day} other{For {days} days}}'**
  String prescriptionDuration(int days);

  /// No description provided for @prescriptionCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected: {collected} · Left: {left}'**
  String prescriptionCollected(Object collected, Object left);

  /// No description provided for @prescriptionPatientHintsIssued.
  ///
  /// In en, this message translates to:
  /// **'Ready to collect at a pharmacy of the hospital. Bring your ID.'**
  String get prescriptionPatientHintsIssued;

  /// No description provided for @prescriptionPatientHintsPartiallyCollected.
  ///
  /// In en, this message translates to:
  /// **'Some medicine is left to collect at a pharmacy of the hospital. Bring your ID.'**
  String get prescriptionPatientHintsPartiallyCollected;

  /// No description provided for @prescriptionPatientHintsCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by your doctor. Do not collect it.'**
  String get prescriptionPatientHintsCancelled;

  /// No description provided for @prescriptionSemiControlledHint.
  ///
  /// In en, this message translates to:
  /// **'Collect it at a pharmacy of the hospital. Bring your ID card and the signed paper from your doctor.'**
  String get prescriptionSemiControlledHint;

  /// No description provided for @prescriptionAmount2.
  ///
  /// In en, this message translates to:
  /// **'Nothing today'**
  String get prescriptionAmount2;

  /// No description provided for @prescriptionAmount3.
  ///
  /// In en, this message translates to:
  /// **'{amount} can be collected now'**
  String prescriptionAmount3(Object amount);

  /// No description provided for @prescriptionRestOn.
  ///
  /// In en, this message translates to:
  /// **'The rest from {day}'**
  String prescriptionRestOn(Object day);

  /// No description provided for @prescriptionFormsTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get prescriptionFormsTablet;

  /// No description provided for @prescriptionFormsCapsule.
  ///
  /// In en, this message translates to:
  /// **'Capsule'**
  String get prescriptionFormsCapsule;

  /// No description provided for @prescriptionFormsLiquid.
  ///
  /// In en, this message translates to:
  /// **'Liquid'**
  String get prescriptionFormsLiquid;

  /// No description provided for @prescriptionFormsInjection.
  ///
  /// In en, this message translates to:
  /// **'Injection'**
  String get prescriptionFormsInjection;

  /// No description provided for @prescriptionFormsCream.
  ///
  /// In en, this message translates to:
  /// **'Cream'**
  String get prescriptionFormsCream;

  /// No description provided for @prescriptionFormsInhaler.
  ///
  /// In en, this message translates to:
  /// **'Inhaler'**
  String get prescriptionFormsInhaler;

  /// No description provided for @prescriptionFormsPatch.
  ///
  /// In en, this message translates to:
  /// **'Patch'**
  String get prescriptionFormsPatch;

  /// No description provided for @prescriptionFormsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get prescriptionFormsOther;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'My data'**
  String get privacyTitle;

  /// No description provided for @privacyTitleOf.
  ///
  /// In en, this message translates to:
  /// **'Data of {name}'**
  String privacyTitleOf(Object name);

  /// No description provided for @privacyProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyProfileTitle;

  /// No description provided for @privacyProfileBody.
  ///
  /// In en, this message translates to:
  /// **'See how your data is used, save a copy, or ask for a correction.'**
  String get privacyProfileBody;

  /// No description provided for @privacyNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get privacyNoticeTitle;

  /// No description provided for @privacyAnswersFor.
  ///
  /// In en, this message translates to:
  /// **'Who answers for your data'**
  String get privacyAnswersFor;

  /// No description provided for @privacyRead.
  ///
  /// In en, this message translates to:
  /// **'I have read this'**
  String get privacyRead;

  /// No description provided for @privacyEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get privacyEnglish;

  /// No description provided for @privacyCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'A copy of your data'**
  String get privacyCopyTitle;

  /// No description provided for @privacyCopyBody.
  ///
  /// In en, this message translates to:
  /// **'Everything a hospital holds about you in CareTrack, with your files, in one ZIP. You may have to sign in again first, so nobody else can take it from your phone. The file is not locked: keep it somewhere only you can open.'**
  String get privacyCopyBody;

  /// No description provided for @privacyNotPatient.
  ///
  /// In en, this message translates to:
  /// **'You are not a patient at a hospital here, so there is no medical record to copy.'**
  String get privacyNotPatient;

  /// No description provided for @privacySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get privacySave;

  /// No description provided for @privacySaved.
  ///
  /// In en, this message translates to:
  /// **'Your copy is saved.'**
  String get privacySaved;

  /// No description provided for @privacyOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'That was another account. Sign in again with your own.'**
  String get privacyOtherAccount;

  /// No description provided for @privacyAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about your data'**
  String get privacyAskTitle;

  /// No description provided for @privacyOrganization.
  ///
  /// In en, this message translates to:
  /// **'Who to ask'**
  String get privacyOrganization;

  /// No description provided for @privacyKind.
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get privacyKind;

  /// No description provided for @privacyDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get privacyDetails;

  /// No description provided for @privacyDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'For example what is wrong and what it should be.'**
  String get privacyDetailsHint;

  /// No description provided for @privacyStopUseHint.
  ///
  /// In en, this message translates to:
  /// **'Medical records must be kept for at least 10 years, so they cannot be deleted. Other uses can be stopped.'**
  String get privacyStopUseHint;

  /// No description provided for @privacySend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get privacySend;

  /// No description provided for @privacySent.
  ///
  /// In en, this message translates to:
  /// **'Your request was sent. You get the answer here.'**
  String get privacySent;

  /// No description provided for @privacyMineTitle.
  ///
  /// In en, this message translates to:
  /// **'Your requests'**
  String get privacyMineTitle;

  /// No description provided for @privacyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get privacyEmpty;

  /// No description provided for @privacyEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'What you ask above shows here with its answer.'**
  String get privacyEmptyHint;

  /// No description provided for @privacyAsked.
  ///
  /// In en, this message translates to:
  /// **'{organization} · Asked {when}'**
  String privacyAsked(Object organization, Object when);

  /// No description provided for @privacyDue.
  ///
  /// In en, this message translates to:
  /// **'Answer by {when}'**
  String privacyDue(Object when);

  /// No description provided for @privacyAnsweredBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String privacyAnsweredBy(Object name);

  /// No description provided for @privacyComplain.
  ///
  /// In en, this message translates to:
  /// **'Not satisfied? You can complain to the Personal Data Protection Authority at www.pdp.gov.bh.'**
  String get privacyComplain;

  /// No description provided for @privacyWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get privacyWithdraw;

  /// No description provided for @privacyWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this request?'**
  String get privacyWithdrawTitle;

  /// No description provided for @privacyWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody will answer it. You can send a new one later.'**
  String get privacyWithdrawBody;

  /// No description provided for @privacyWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn.'**
  String get privacyWithdrawn;

  /// No description provided for @privacyAnswerOnWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open the CareTrack website to answer privacy requests.'**
  String get privacyAnswerOnWebsite;

  /// No description provided for @privacyKindsCorrection.
  ///
  /// In en, this message translates to:
  /// **'Correct my details'**
  String get privacyKindsCorrection;

  /// No description provided for @privacyKindsStopUse.
  ///
  /// In en, this message translates to:
  /// **'Stop a use of my data'**
  String get privacyKindsStopUse;

  /// No description provided for @privacyKindsProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a privacy problem'**
  String get privacyKindsProblem;

  /// No description provided for @profileViewProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileViewProfile;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your CareTrack account, where you are registered, and your preferences.'**
  String get profileSubtitle;

  /// No description provided for @profileUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get profileUsername;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmail;

  /// No description provided for @profileAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get profileAccountType;

  /// No description provided for @profileHospitalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you are registered'**
  String get profileHospitalsTitle;

  /// No description provided for @profileOrganizationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Organizations you work for'**
  String get profileOrganizationsTitle;

  /// No description provided for @profileNoPlaces.
  ///
  /// In en, this message translates to:
  /// **'You are not registered at a hospital yet.'**
  String get profileNoPlaces;

  /// No description provided for @profilePreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profilePreferencesTitle;

  /// No description provided for @profileTheme.
  ///
  /// In en, this message translates to:
  /// **'Light or dark theme'**
  String get profileTheme;

  /// No description provided for @profileThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Your choice is kept on this device.'**
  String get profileThemeHint;

  /// No description provided for @profileSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign-in and security'**
  String get profileSecurityTitle;

  /// No description provided for @profileSecurityBody.
  ///
  /// In en, this message translates to:
  /// **'Change your password, email or phone number in your CareTrack sign-in account.'**
  String get profileSecurityBody;

  /// No description provided for @profileCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy the sign-in account link'**
  String get profileCopyLink;

  /// No description provided for @profileLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied. Open it in your browser.'**
  String get profileLinkCopied;

  /// No description provided for @searchSelectSearch.
  ///
  /// In en, this message translates to:
  /// **'Type to search'**
  String get searchSelectSearch;

  /// No description provided for @searchSelectEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches.'**
  String get searchSelectEmpty;

  /// No description provided for @shiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get shiftTitle;

  /// No description provided for @shiftSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who works when. A booking can only be confirmed inside the doctor\'s shift.'**
  String get shiftSubtitle;

  /// No description provided for @shiftAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a shift'**
  String get shiftAddTitle;

  /// No description provided for @shiftClinician.
  ///
  /// In en, this message translates to:
  /// **'Doctor or nurse'**
  String get shiftClinician;

  /// No description provided for @shiftDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get shiftDate;

  /// No description provided for @shiftStart.
  ///
  /// In en, this message translates to:
  /// **'Starts at'**
  String get shiftStart;

  /// No description provided for @shiftLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get shiftLength;

  /// No description provided for @shiftHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String shiftHours(Object hours);

  /// No description provided for @shiftAdd.
  ///
  /// In en, this message translates to:
  /// **'Add shift'**
  String get shiftAdd;

  /// No description provided for @shiftAdded.
  ///
  /// In en, this message translates to:
  /// **'Shift added.'**
  String get shiftAdded;

  /// No description provided for @shiftNoClinicians.
  ///
  /// In en, this message translates to:
  /// **'No doctors or nurses have a clinical role at this hospital yet.'**
  String get shiftNoClinicians;

  /// No description provided for @shiftEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get shiftEveryone;

  /// No description provided for @shiftEmpty.
  ///
  /// In en, this message translates to:
  /// **'No upcoming shifts.'**
  String get shiftEmpty;

  /// No description provided for @shiftEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add a shift so booking requests in that time can be confirmed.'**
  String get shiftEmptyHint;

  /// No description provided for @shiftOnShift.
  ///
  /// In en, this message translates to:
  /// **'On shift'**
  String get shiftOnShift;

  /// No description provided for @shiftShiftEnded.
  ///
  /// In en, this message translates to:
  /// **'Shift ended'**
  String get shiftShiftEnded;

  /// No description provided for @shiftStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Starts in {label}'**
  String shiftStartsIn(Object label);

  /// No description provided for @shiftRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get shiftRemove;

  /// No description provided for @shiftRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this shift?'**
  String get shiftRemoveTitle;

  /// No description provided for @shiftRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Bookings in this time can no longer be confirmed for this person.'**
  String get shiftRemoveBody;

  /// No description provided for @shiftRemoved.
  ///
  /// In en, this message translates to:
  /// **'Shift removed.'**
  String get shiftRemoved;

  /// No description provided for @shiftInPast.
  ///
  /// In en, this message translates to:
  /// **'Choose a start time in the future.'**
  String get shiftInPast;

  /// No description provided for @shiftPickClinician.
  ///
  /// In en, this message translates to:
  /// **'Choose who works this shift.'**
  String get shiftPickClinician;

  /// No description provided for @shiftPreview.
  ///
  /// In en, this message translates to:
  /// **'New shift'**
  String get shiftPreview;

  /// No description provided for @signUpCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpCreateAccount;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish signing up'**
  String get signUpTitle;

  /// No description provided for @signUpLead.
  ///
  /// In en, this message translates to:
  /// **'Tell us a little about you and choose the hospital you visit. You can book there as soon as you finish.'**
  String get signUpLead;

  /// No description provided for @signUpSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as'**
  String get signUpSignedInAs;

  /// No description provided for @signUpAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get signUpAboutTitle;

  /// No description provided for @signUpGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get signUpGender;

  /// No description provided for @signUpFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get signUpFemale;

  /// No description provided for @signUpMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get signUpMale;

  /// No description provided for @signUpMaritalStatus.
  ///
  /// In en, this message translates to:
  /// **'Marital status'**
  String get signUpMaritalStatus;

  /// No description provided for @signUpSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get signUpSingle;

  /// No description provided for @signUpMarried.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get signUpMarried;

  /// No description provided for @signUpDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get signUpDateOfBirth;

  /// No description provided for @signUpDateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'It can be entered only once'**
  String get signUpDateOfBirthHint;

  /// No description provided for @signUpPhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get signUpPhone;

  /// No description provided for @signUpPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, with the country code, for example +97333123456'**
  String get signUpPhoneHint;

  /// No description provided for @signUpPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Start with + and the country code, digits only.'**
  String get signUpPhoneInvalid;

  /// No description provided for @signUpHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you live'**
  String get signUpHomeTitle;

  /// No description provided for @signUpNationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get signUpNationality;

  /// No description provided for @signUpResidenceCountry.
  ///
  /// In en, this message translates to:
  /// **'Country you live in'**
  String get signUpResidenceCountry;

  /// No description provided for @signUpResidenceCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get signUpResidenceCity;

  /// No description provided for @signUpAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get signUpAddress;

  /// No description provided for @signUpAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter your address.'**
  String get signUpAddressInvalid;

  /// No description provided for @signUpHospitalTitle.
  ///
  /// In en, this message translates to:
  /// **'Your hospital'**
  String get signUpHospitalTitle;

  /// No description provided for @signUpHospitalLead.
  ///
  /// In en, this message translates to:
  /// **'Hospitals in or serving your city come first.'**
  String get signUpHospitalLead;

  /// No description provided for @signUpHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get signUpHospital;

  /// No description provided for @signUpHospitalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type to find a hospital'**
  String get signUpHospitalPlaceholder;

  /// No description provided for @signUpChoose.
  ///
  /// In en, this message translates to:
  /// **'Type to search'**
  String get signUpChoose;

  /// No description provided for @signUpRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get signUpRequired;

  /// No description provided for @signUpSubmit.
  ///
  /// In en, this message translates to:
  /// **'Finish signing up'**
  String get signUpSubmit;

  /// No description provided for @signUpMissing.
  ///
  /// In en, this message translates to:
  /// **'Fill in the highlighted fields first.'**
  String get signUpMissing;

  /// No description provided for @signUpDone.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CareTrack. Your account is ready.'**
  String get signUpDone;

  /// No description provided for @signUpUseAnother.
  ///
  /// In en, this message translates to:
  /// **'Use another account'**
  String get signUpUseAnother;

  /// No description provided for @signUpPatientNote.
  ///
  /// In en, this message translates to:
  /// **'Every new account starts as a patient. Hospital staff get their access from an administrator.'**
  String get signUpPatientNote;

  /// No description provided for @staffRequestNav.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get staffRequestNav;

  /// No description provided for @staffRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get staffRequestTitle;

  /// No description provided for @staffRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask HR for a letter, a certificate, a correction or anything else that is not leave.'**
  String get staffRequestSubtitle;

  /// No description provided for @staffRequestNewRequest.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get staffRequestNewRequest;

  /// No description provided for @staffRequestType.
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get staffRequestType;

  /// No description provided for @staffRequestDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get staffRequestDetails;

  /// No description provided for @staffRequestDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'For example who the letter is for, or what should be corrected.'**
  String get staffRequestDetailsHint;

  /// No description provided for @staffRequestSend.
  ///
  /// In en, this message translates to:
  /// **'Send to HR'**
  String get staffRequestSend;

  /// No description provided for @staffRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Your request was sent to HR.'**
  String get staffRequestSent;

  /// No description provided for @staffRequestEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests yet.'**
  String get staffRequestEmpty;

  /// No description provided for @staffRequestEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Your requests to HR show up here.'**
  String get staffRequestEmptyHint;

  /// No description provided for @staffRequestCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get staffRequestCancel;

  /// No description provided for @staffRequestCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this request?'**
  String get staffRequestCancelTitle;

  /// No description provided for @staffRequestCancelBody.
  ///
  /// In en, this message translates to:
  /// **'HR will no longer see it as waiting.'**
  String get staffRequestCancelBody;

  /// No description provided for @staffRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled.'**
  String get staffRequestCancelled;

  /// No description provided for @staffRequestRaised.
  ///
  /// In en, this message translates to:
  /// **'Raised {when}'**
  String staffRequestRaised(Object when);

  /// No description provided for @staffRequestDecidedBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String staffRequestDecidedBy(Object name);

  /// No description provided for @staffRequestNavHr.
  ///
  /// In en, this message translates to:
  /// **'Staff requests'**
  String get staffRequestNavHr;

  /// No description provided for @staffRequestHrTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff requests'**
  String get staffRequestHrTitle;

  /// No description provided for @staffRequestHrSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What the people at your hospitals ask HR for. Approve or reject what is waiting.'**
  String get staffRequestHrSubtitle;

  /// No description provided for @staffRequestHrEmpty.
  ///
  /// In en, this message translates to:
  /// **'No staff requests here'**
  String get staffRequestHrEmpty;

  /// No description provided for @staffRequestHrEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try another status.'**
  String get staffRequestHrEmptyHint;

  /// No description provided for @staffRequestAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get staffRequestAll;

  /// No description provided for @staffRequestApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get staffRequestApprove;

  /// No description provided for @staffRequestReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get staffRequestReject;

  /// No description provided for @staffRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s request approved.'**
  String staffRequestApproved(Object name);

  /// No description provided for @staffRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s request rejected.'**
  String staffRequestRejected(Object name);

  /// No description provided for @staffRequestRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this request?'**
  String get staffRequestRejectTitle;

  /// No description provided for @staffRequestRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} asked for: {type}. Say why it is rejected.'**
  String staffRequestRejectMessage(Object name, Object type);

  /// No description provided for @staffRequestRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Why'**
  String get staffRequestRejectReason;

  /// No description provided for @staffRequestTypesEmploymentLetter.
  ///
  /// In en, this message translates to:
  /// **'Employment letter'**
  String get staffRequestTypesEmploymentLetter;

  /// No description provided for @staffRequestTypesSalaryCertificate.
  ///
  /// In en, this message translates to:
  /// **'Salary certificate'**
  String get staffRequestTypesSalaryCertificate;

  /// No description provided for @staffRequestTypesDataCorrection.
  ///
  /// In en, this message translates to:
  /// **'Data correction'**
  String get staffRequestTypesDataCorrection;

  /// No description provided for @staffRequestTypesGeneral.
  ///
  /// In en, this message translates to:
  /// **'General HR request'**
  String get staffRequestTypesGeneral;

  /// No description provided for @staffNavQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get staffNavQueue;

  /// No description provided for @staffNavDesk.
  ///
  /// In en, this message translates to:
  /// **'Desk'**
  String get staffNavDesk;

  /// No description provided for @staffNavShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get staffNavShifts;

  /// No description provided for @staffNavMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get staffNavMore;

  /// No description provided for @staffQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking queue'**
  String get staffQueueTitle;

  /// No description provided for @staffQueueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests waiting for a decision, oldest first.'**
  String get staffQueueSubtitle;

  /// No description provided for @staffQueueEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests are waiting.'**
  String get staffQueueEmpty;

  /// No description provided for @staffQueueEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'New booking requests from patients show up here.'**
  String get staffQueueEmptyHint;

  /// No description provided for @staffConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get staffConfirm;

  /// No description provided for @staffConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Request confirmed. The patient now has an appointment.'**
  String get staffConfirmed;

  /// No description provided for @staffReject.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get staffReject;

  /// No description provided for @staffRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline this request?'**
  String get staffRejectTitle;

  /// No description provided for @staffRejectBody.
  ///
  /// In en, this message translates to:
  /// **'The patient sees your reason and can book another time.'**
  String get staffRejectBody;

  /// No description provided for @staffRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for the patient'**
  String get staffRejectReason;

  /// No description provided for @staffRejected.
  ///
  /// In en, this message translates to:
  /// **'Request declined.'**
  String get staffRejected;

  /// No description provided for @staffWithClinician.
  ///
  /// In en, this message translates to:
  /// **'with {clinician}'**
  String staffWithClinician(Object clinician);

  /// No description provided for @staffDeskTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments desk'**
  String get staffDeskTitle;

  /// No description provided for @staffDeskSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check patients in, and close visits that did not happen.'**
  String get staffDeskSubtitle;

  /// No description provided for @staffDeskEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here right now.'**
  String get staffDeskEmpty;

  /// No description provided for @staffDeskEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Confirmed appointments show up here.'**
  String get staffDeskEmptyHint;

  /// No description provided for @staffWaitingToArrive.
  ///
  /// In en, this message translates to:
  /// **'Waiting to arrive'**
  String get staffWaitingToArrive;

  /// No description provided for @staffCheckedInTab.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get staffCheckedInTab;

  /// No description provided for @staffCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get staffCheckIn;

  /// No description provided for @staffCheckInTitle.
  ///
  /// In en, this message translates to:
  /// **'How was the identity checked?'**
  String get staffCheckInTitle;

  /// No description provided for @staffCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Patient checked in.'**
  String get staffCheckedIn;

  /// No description provided for @staffNoShow.
  ///
  /// In en, this message translates to:
  /// **'Did not arrive'**
  String get staffNoShow;

  /// No description provided for @staffNoShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Record that the patient did not arrive?'**
  String get staffNoShowTitle;

  /// No description provided for @staffNoShowBody.
  ///
  /// In en, this message translates to:
  /// **'The visit closes as missed and the patient sees your note.'**
  String get staffNoShowBody;

  /// No description provided for @staffNoShowReason.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get staffNoShowReason;

  /// No description provided for @staffNoShowDone.
  ///
  /// In en, this message translates to:
  /// **'Recorded as missed.'**
  String get staffNoShowDone;

  /// No description provided for @staffNotSeen.
  ///
  /// In en, this message translates to:
  /// **'Not seen'**
  String get staffNotSeen;

  /// No description provided for @staffNotSeenTitle.
  ///
  /// In en, this message translates to:
  /// **'Close this visit as not seen?'**
  String get staffNotSeenTitle;

  /// No description provided for @staffNotSeenBody.
  ///
  /// In en, this message translates to:
  /// **'The patient was checked in but the consultation never started.'**
  String get staffNotSeenBody;

  /// No description provided for @staffNotSeenReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get staffNotSeenReason;

  /// No description provided for @staffNotSeenDone.
  ///
  /// In en, this message translates to:
  /// **'Visit closed as not seen.'**
  String get staffNotSeenDone;

  /// No description provided for @staffVerificationIdCard.
  ///
  /// In en, this message translates to:
  /// **'ID card'**
  String get staffVerificationIdCard;

  /// No description provided for @staffVerificationPassport.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get staffVerificationPassport;

  /// No description provided for @staffVerificationHospitalRecord.
  ///
  /// In en, this message translates to:
  /// **'Hospital record'**
  String get staffVerificationHospitalRecord;

  /// No description provided for @staffOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staffOverviewTitle;

  /// No description provided for @staffNoStaffHospital.
  ///
  /// In en, this message translates to:
  /// **'You do not work at a hospital in CareTrack yet.'**
  String get staffNoStaffHospital;

  /// No description provided for @staffNoStaffHospitalHint.
  ///
  /// In en, this message translates to:
  /// **'Ask your administrator to give you a role at your hospital.'**
  String get staffNoStaffHospitalHint;

  /// No description provided for @staffLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'This screen is not open to you here.'**
  String get staffLockedTitle;

  /// No description provided for @staffLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Pick another hospital, or ask your administrator for access.'**
  String get staffLockedHint;

  /// No description provided for @takeoverAskedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} asks you to take over this visit'**
  String takeoverAskedTitle(Object name);

  /// No description provided for @takeoverAskedHint.
  ///
  /// In en, this message translates to:
  /// **'If you take over, you become responsible for the patient and get the room now.'**
  String get takeoverAskedHint;

  /// No description provided for @takeoverAccept.
  ///
  /// In en, this message translates to:
  /// **'Take over'**
  String get takeoverAccept;

  /// No description provided for @takeoverDecline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t take over'**
  String get takeoverDecline;

  /// No description provided for @takeoverAccepted.
  ///
  /// In en, this message translates to:
  /// **'You are now responsible for this visit.'**
  String get takeoverAccepted;

  /// No description provided for @takeoverDeclined.
  ///
  /// In en, this message translates to:
  /// **'Answered: you can\'t take over.'**
  String get takeoverDeclined;

  /// No description provided for @takeoverWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to answer'**
  String takeoverWaitingTitle(Object name);

  /// No description provided for @takeoverWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'The responsible doctor does not change until they accept.'**
  String get takeoverWaitingHint;

  /// No description provided for @takeoverWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get takeoverWithdraw;

  /// No description provided for @takeoverWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn.'**
  String get takeoverWithdrawn;

  /// No description provided for @takeoverInRoom.
  ///
  /// In en, this message translates to:
  /// **'In the room'**
  String get takeoverInRoom;

  /// No description provided for @takeoverFree.
  ///
  /// In en, this message translates to:
  /// **'At work and free: is asked first'**
  String get takeoverFree;

  /// No description provided for @takeoverAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask to take over'**
  String get takeoverAsk;

  /// No description provided for @takeoverAsked.
  ///
  /// In en, this message translates to:
  /// **'{name} was asked to take over.'**
  String takeoverAsked(Object name);

  /// No description provided for @teamNavTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get teamNavTeam;

  /// No description provided for @teamTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'My team'**
  String get teamTeamTitle;

  /// No description provided for @teamTeamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The people who report to you, and the people who report to them.'**
  String get teamTeamSubtitle;

  /// No description provided for @teamTeamEmpty.
  ///
  /// In en, this message translates to:
  /// **'No one reports to you'**
  String get teamTeamEmpty;

  /// No description provided for @teamTeamEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'When you manage a department, or HR sets you as someone\'s manager, your team shows here.'**
  String get teamTeamEmptyHint;

  /// No description provided for @teamReports.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 report} other{{count} reports}}'**
  String teamReports(int count);

  /// No description provided for @teamNavDepartment.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get teamNavDepartment;

  /// No description provided for @teamDepartmentTitle.
  ///
  /// In en, this message translates to:
  /// **'My department'**
  String get teamDepartmentTitle;

  /// No description provided for @teamDepartmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your colleagues in the departments you work in, and the departments under them.'**
  String get teamDepartmentSubtitle;

  /// No description provided for @teamDepartmentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not linked to a department'**
  String get teamDepartmentEmpty;

  /// No description provided for @teamDepartmentEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'HR links you to a position in a department; your colleagues then show here.'**
  String get teamDepartmentEmptyHint;

  /// No description provided for @teamPeople.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String teamPeople(int count);

  /// No description provided for @teamYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get teamYou;

  /// No description provided for @teamMain.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get teamMain;

  /// No description provided for @teamNoOne.
  ///
  /// In en, this message translates to:
  /// **'No one here yet.'**
  String get teamNoOne;

  /// No description provided for @testTitle.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get testTitle;

  /// No description provided for @testOne.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get testOne;

  /// No description provided for @testVisitNotStarted.
  ///
  /// In en, this message translates to:
  /// **'You can order tests once the visit has started.'**
  String get testVisitNotStarted;

  /// No description provided for @testNothingOrdered.
  ///
  /// In en, this message translates to:
  /// **'No tests ordered yet'**
  String get testNothingOrdered;

  /// No description provided for @testKindsLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get testKindsLaboratory;

  /// No description provided for @testKindsImaging.
  ///
  /// In en, this message translates to:
  /// **'Imaging'**
  String get testKindsImaging;

  /// No description provided for @testPrioritiesRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get testPrioritiesRoutine;

  /// No description provided for @testPrioritiesUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get testPrioritiesUrgent;

  /// No description provided for @testOrder.
  ///
  /// In en, this message translates to:
  /// **'Order tests'**
  String get testOrder;

  /// No description provided for @testPickTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get testPickTest;

  /// No description provided for @testAddTest.
  ///
  /// In en, this message translates to:
  /// **'Add a test'**
  String get testAddTest;

  /// No description provided for @testAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another test'**
  String get testAddAnother;

  /// No description provided for @testRemoveTest.
  ///
  /// In en, this message translates to:
  /// **'Remove test {number}'**
  String testRemoveTest(Object number);

  /// No description provided for @testAlreadyOnList.
  ///
  /// In en, this message translates to:
  /// **'This test is already on the list.'**
  String get testAlreadyOnList;

  /// No description provided for @testQuestion.
  ///
  /// In en, this message translates to:
  /// **'What do you want to know?'**
  String get testQuestion;

  /// No description provided for @testQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'The laboratory or imaging reads this. For example: tired for a month, anaemia?'**
  String get testQuestionHint;

  /// No description provided for @testCheckList.
  ///
  /// In en, this message translates to:
  /// **'Check the list'**
  String get testCheckList;

  /// No description provided for @testConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Check before you order'**
  String get testConfirmTitle;

  /// No description provided for @testConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Tell the patient what to do before each test. They also see it under My results.'**
  String get testConfirmHint;

  /// No description provided for @testNoPreparation.
  ///
  /// In en, this message translates to:
  /// **'No preparation written for this test.'**
  String get testNoPreparation;

  /// No description provided for @testChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get testChange;

  /// No description provided for @testOrdered.
  ///
  /// In en, this message translates to:
  /// **'Tests ordered.'**
  String get testOrdered;

  /// No description provided for @testAlreadySaved.
  ///
  /// In en, this message translates to:
  /// **'An earlier version of this was saved, this one was not. The latest is now shown.'**
  String get testAlreadySaved;

  /// No description provided for @testVisitNotReady.
  ///
  /// In en, this message translates to:
  /// **'Tests can be ordered once the visit has started.'**
  String get testVisitNotReady;

  /// No description provided for @testOrderedBy.
  ///
  /// In en, this message translates to:
  /// **'Ordered by {name} · {time}'**
  String testOrderedBy(Object name, Object time);

  /// No description provided for @testQuestionLine.
  ///
  /// In en, this message translates to:
  /// **'Question: {question}'**
  String testQuestionLine(Object question);

  /// No description provided for @testPreparationLine.
  ///
  /// In en, this message translates to:
  /// **'Before the test: {preparation}'**
  String testPreparationLine(Object preparation);

  /// No description provided for @testClosedBy.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String testClosedBy(Object reason);

  /// No description provided for @testClosedBy2.
  ///
  /// In en, this message translates to:
  /// **'Reason ({closedBy}): {reason}'**
  String testClosedBy2(Object closedBy, Object reason);

  /// No description provided for @testCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel test'**
  String get testCancel;

  /// No description provided for @testCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel {test}?'**
  String testCancelTitle(Object test);

  /// No description provided for @testCancelHint.
  ///
  /// In en, this message translates to:
  /// **'It will not be done. This cannot be undone; you can order it again.'**
  String get testCancelHint;

  /// No description provided for @testReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get testReason;

  /// No description provided for @testCancelled.
  ///
  /// In en, this message translates to:
  /// **'Test cancelled.'**
  String get testCancelled;

  /// No description provided for @testRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get testRange;

  /// No description provided for @testNoRange.
  ///
  /// In en, this message translates to:
  /// **'No range'**
  String get testNoRange;

  /// No description provided for @testRangeBetween.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high}'**
  String testRangeBetween(Object low, Object high);

  /// No description provided for @testRangeFrom.
  ///
  /// In en, this message translates to:
  /// **'{low} or more'**
  String testRangeFrom(Object low);

  /// No description provided for @testRangeUpTo.
  ///
  /// In en, this message translates to:
  /// **'{high} or less'**
  String testRangeUpTo(Object high);

  /// No description provided for @testFindings.
  ///
  /// In en, this message translates to:
  /// **'Findings'**
  String get testFindings;

  /// No description provided for @testConclusion.
  ///
  /// In en, this message translates to:
  /// **'Conclusion'**
  String get testConclusion;

  /// No description provided for @testSentBy.
  ///
  /// In en, this message translates to:
  /// **'Sent by {name}, {time}'**
  String testSentBy(Object name, Object time);

  /// No description provided for @testCorrectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Corrected: {reason}'**
  String testCorrectedBecause(Object reason);

  /// No description provided for @testReviewedBy.
  ///
  /// In en, this message translates to:
  /// **'Reviewed by {name}, {time}'**
  String testReviewedBy(Object name, Object time);

  /// No description provided for @testNoteForPatient.
  ///
  /// In en, this message translates to:
  /// **'Note for the patient'**
  String get testNoteForPatient;

  /// No description provided for @testDoctorsNote.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s note'**
  String get testDoctorsNote;

  /// No description provided for @testNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What it means and what comes next. The patient reads it with the result.'**
  String get testNoteHint;

  /// No description provided for @testUrgentResult.
  ///
  /// In en, this message translates to:
  /// **'Urgent result'**
  String get testUrgentResult;

  /// No description provided for @testShowEarlier.
  ///
  /// In en, this message translates to:
  /// **'Show earlier versions'**
  String get testShowEarlier;

  /// No description provided for @testHideEarlier.
  ///
  /// In en, this message translates to:
  /// **'Hide earlier versions'**
  String get testHideEarlier;

  /// No description provided for @testEarlierNote.
  ///
  /// In en, this message translates to:
  /// **'Earlier version. A correction replaced it.'**
  String get testEarlierNote;

  /// No description provided for @testReview.
  ///
  /// In en, this message translates to:
  /// **'Review result'**
  String get testReview;

  /// No description provided for @testCorrectedMeanwhile.
  ///
  /// In en, this message translates to:
  /// **'This result was corrected meanwhile. Read the new one before you review it.'**
  String get testCorrectedMeanwhile;

  /// No description provided for @testNoteOutdated.
  ///
  /// In en, this message translates to:
  /// **'This result was corrected after you started the note. Read it again.'**
  String get testNoteOutdated;

  /// No description provided for @testReadAgain.
  ///
  /// In en, this message translates to:
  /// **'I have read it'**
  String get testReadAgain;

  /// No description provided for @testReviewDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as reviewed'**
  String get testReviewDone;

  /// No description provided for @testReviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed. The patient can now read the result.'**
  String get testReviewed;

  /// No description provided for @testNothingToReviewHere.
  ///
  /// In en, this message translates to:
  /// **'This result does not need a review any more.'**
  String get testNothingToReviewHere;

  /// No description provided for @testNavResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get testNavResults;

  /// No description provided for @testToReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Results to review'**
  String get testToReviewTitle;

  /// No description provided for @testToReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Results of your patients that no doctor has reviewed yet, urgent first.'**
  String get testToReviewSubtitle;

  /// No description provided for @testNoResultsWaiting.
  ///
  /// In en, this message translates to:
  /// **'No results waiting'**
  String get testNoResultsWaiting;

  /// No description provided for @testNoResultsWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'You are notified when a result arrives.'**
  String get testNoResultsWaitingHint;

  /// No description provided for @testBorn.
  ///
  /// In en, this message translates to:
  /// **'Born {date}'**
  String testBorn(Object date);

  /// No description provided for @testBornUnknown.
  ///
  /// In en, this message translates to:
  /// **'Date of birth not recorded'**
  String get testBornUnknown;

  /// No description provided for @testMyTitle.
  ///
  /// In en, this message translates to:
  /// **'My results'**
  String get testMyTitle;

  /// No description provided for @testMyOne.
  ///
  /// In en, this message translates to:
  /// **'My test'**
  String get testMyOne;

  /// No description provided for @testMySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tests your doctors ordered, and the results they reviewed.'**
  String get testMySubtitle;

  /// No description provided for @testNoTests.
  ///
  /// In en, this message translates to:
  /// **'No tests yet'**
  String get testNoTests;

  /// No description provided for @testNoTestsHint.
  ///
  /// In en, this message translates to:
  /// **'Tests your doctor orders appear here.'**
  String get testNoTestsHint;

  /// No description provided for @testDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get testDoctor;

  /// No description provided for @testHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get testHospital;

  /// No description provided for @testOrderedOn.
  ///
  /// In en, this message translates to:
  /// **'Ordered on'**
  String get testOrderedOn;

  /// No description provided for @testPreparation.
  ///
  /// In en, this message translates to:
  /// **'Before the test'**
  String get testPreparation;

  /// No description provided for @testResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get testResult;

  /// No description provided for @testPatientNoteResultedCorrecting.
  ///
  /// In en, this message translates to:
  /// **'This result is being corrected. Your doctor will look at it again.'**
  String get testPatientNoteResultedCorrecting;

  /// No description provided for @testPatientNoteResulted.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your doctor. You can read the result once they have reviewed it.'**
  String get testPatientNoteResulted;

  /// No description provided for @testPatientNoteOrdered.
  ///
  /// In en, this message translates to:
  /// **'This test still has to be done. Bring your ID.'**
  String get testPatientNoteOrdered;

  /// No description provided for @testPatientNoteStarted.
  ///
  /// In en, this message translates to:
  /// **'This test is being done.'**
  String get testPatientNoteStarted;

  /// No description provided for @testPatientNoteStopped.
  ///
  /// In en, this message translates to:
  /// **'This test could not be done. Ask your doctor what comes next.'**
  String get testPatientNoteStopped;

  /// No description provided for @testPatientNoteCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your doctor cancelled this test. You do not have to do it.'**
  String get testPatientNoteCancelled;

  /// No description provided for @visitPlacePlannedRoom.
  ///
  /// In en, this message translates to:
  /// **'{room} (planned)'**
  String visitPlacePlannedRoom(String room);

  /// No description provided for @visitPlaceRoomToBeSet.
  ///
  /// In en, this message translates to:
  /// **'Room to be set'**
  String get visitPlaceRoomToBeSet;

  /// No description provided for @visitPlaceClinicianTitlesDoctor.
  ///
  /// In en, this message translates to:
  /// **'Dr.'**
  String get visitPlaceClinicianTitlesDoctor;

  /// No description provided for @visitPlaceClinicianTitlesNurse.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get visitPlaceClinicianTitlesNurse;

  /// No description provided for @visitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get visitTitle;

  /// No description provided for @visitSection.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get visitSection;

  /// No description provided for @visitPatientNotArrived.
  ///
  /// In en, this message translates to:
  /// **'The patient has not been checked in.'**
  String get visitPatientNotArrived;

  /// No description provided for @visitNoRoom.
  ///
  /// In en, this message translates to:
  /// **'You have no room planned today. Ask the scheduler to plan one.'**
  String get visitNoRoom;

  /// No description provided for @visitCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in to {room}'**
  String visitCheckIn(Object room);

  /// No description provided for @visitCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'You are checked in to {room}.'**
  String visitCheckedIn(Object room);

  /// No description provided for @visitInRoom.
  ///
  /// In en, this message translates to:
  /// **'You are in {room}, planned until {until}.'**
  String visitInRoom(Object room, Object until);

  /// No description provided for @visitCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Check out'**
  String get visitCheckOut;

  /// No description provided for @visitCheckedOut.
  ///
  /// In en, this message translates to:
  /// **'You checked out of {room}.'**
  String visitCheckedOut(Object room);

  /// No description provided for @visitStart.
  ///
  /// In en, this message translates to:
  /// **'Start visit'**
  String get visitStart;

  /// No description provided for @visitNotStarted.
  ///
  /// In en, this message translates to:
  /// **'This visit has not started yet.'**
  String get visitNotStarted;

  /// No description provided for @visitStarted.
  ///
  /// In en, this message translates to:
  /// **'Visit started.'**
  String get visitStarted;

  /// No description provided for @visitDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get visitDoctor;

  /// No description provided for @visitStartedAt.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get visitStartedAt;

  /// No description provided for @visitEndedAt.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get visitEndedAt;

  /// No description provided for @visitSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get visitSummary;

  /// No description provided for @visitTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get visitTreatments;

  /// No description provided for @visitNoTreatments.
  ///
  /// In en, this message translates to:
  /// **'No treatments recorded yet'**
  String get visitNoTreatments;

  /// No description provided for @visitAddTreatment.
  ///
  /// In en, this message translates to:
  /// **'Add treatment'**
  String get visitAddTreatment;

  /// No description provided for @visitTreatmentAdded.
  ///
  /// In en, this message translates to:
  /// **'Treatment added.'**
  String get visitTreatmentAdded;

  /// No description provided for @visitTreatmentAlreadySaved.
  ///
  /// In en, this message translates to:
  /// **'This treatment was already saved. Check the list.'**
  String get visitTreatmentAlreadySaved;

  /// No description provided for @visitTreatmentType.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get visitTreatmentType;

  /// No description provided for @visitChooseTreatment.
  ///
  /// In en, this message translates to:
  /// **'Choose a treatment'**
  String get visitChooseTreatment;

  /// No description provided for @visitWhatWasDone.
  ///
  /// In en, this message translates to:
  /// **'What was done'**
  String get visitWhatWasDone;

  /// No description provided for @visitOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get visitOutcome;

  /// No description provided for @visitOutcomeLine.
  ///
  /// In en, this message translates to:
  /// **'Outcome: {outcome}'**
  String visitOutcomeLine(Object outcome);

  /// No description provided for @visitTypeDetail.
  ///
  /// In en, this message translates to:
  /// **'{categories} · {minutes} min'**
  String visitTypeDetail(Object categories, Object minutes);

  /// No description provided for @visitHandOver.
  ///
  /// In en, this message translates to:
  /// **'Hand over'**
  String get visitHandOver;

  /// No description provided for @visitHandOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Hand over this visit'**
  String get visitHandOverTitle;

  /// No description provided for @visitHandOverHint.
  ///
  /// In en, this message translates to:
  /// **'A doctor in the room gets the visit at once. A doctor who is free elsewhere is asked first, and you stay responsible until they accept.'**
  String get visitHandOverHint;

  /// No description provided for @visitNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No other doctor of this patient\'s care team is in the room, or at work and free. An administrator can add a doctor to the care team.'**
  String get visitNoCandidates;

  /// No description provided for @visitCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get visitCheckAgain;

  /// No description provided for @visitReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get visitReason;

  /// No description provided for @visitHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Visit handed over to {name}.'**
  String visitHandedOver(Object name);

  /// No description provided for @visitFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish visit'**
  String get visitFinish;

  /// No description provided for @visitFinishTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish this visit'**
  String get visitFinishTitle;

  /// No description provided for @visitFinishHint.
  ///
  /// In en, this message translates to:
  /// **'The patient can read this summary once the visit is finished. It cannot be changed afterwards.'**
  String get visitFinishHint;

  /// No description provided for @visitFinished.
  ///
  /// In en, this message translates to:
  /// **'Visit finished. The patient can now read the summary.'**
  String get visitFinished;

  /// No description provided for @visitCategoriesConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get visitCategoriesConsultation;

  /// No description provided for @visitCategoriesProcedure.
  ///
  /// In en, this message translates to:
  /// **'Procedure'**
  String get visitCategoriesProcedure;

  /// No description provided for @visitCategoriesImaging.
  ///
  /// In en, this message translates to:
  /// **'Imaging'**
  String get visitCategoriesImaging;

  /// No description provided for @visitCategoriesLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get visitCategoriesLaboratory;

  /// No description provided for @visitCategoriesEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get visitCategoriesEmergency;

  /// No description provided for @visitCategoriesTherapy.
  ///
  /// In en, this message translates to:
  /// **'Therapy'**
  String get visitCategoriesTherapy;

  /// No description provided for @attendanceStylesDayPresent.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get attendanceStylesDayPresent;

  /// No description provided for @attendanceStylesDayLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get attendanceStylesDayLate;

  /// No description provided for @attendanceStylesDayAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attendanceStylesDayAbsent;

  /// No description provided for @attendanceStylesDayOnLeave.
  ///
  /// In en, this message translates to:
  /// **'On leave'**
  String get attendanceStylesDayOnLeave;

  /// No description provided for @attendanceStylesDayOffDay.
  ///
  /// In en, this message translates to:
  /// **'Day off'**
  String get attendanceStylesDayOffDay;

  /// No description provided for @attendanceStylesDayNotInYet.
  ///
  /// In en, this message translates to:
  /// **'Not in yet'**
  String get attendanceStylesDayNotInYet;

  /// No description provided for @attendanceStylesDayNoSchedule.
  ///
  /// In en, this message translates to:
  /// **'No hours set'**
  String get attendanceStylesDayNoSchedule;

  /// No description provided for @controlStylesControlStylesSemiControlled.
  ///
  /// In en, this message translates to:
  /// **'Semi-controlled'**
  String get controlStylesControlStylesSemiControlled;

  /// No description provided for @controlStylesControlStylesControlled.
  ///
  /// In en, this message translates to:
  /// **'Controlled'**
  String get controlStylesControlStylesControlled;

  /// No description provided for @fileStylesClosedQuarantined.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the file check'**
  String get fileStylesClosedQuarantined;

  /// No description provided for @fileStylesClosedRejected.
  ///
  /// In en, this message translates to:
  /// **'This file was removed because it may be harmful.'**
  String get fileStylesClosedRejected;

  /// No description provided for @fileStylesClosedRevoked.
  ///
  /// In en, this message translates to:
  /// **'No longer available'**
  String get fileStylesClosedRevoked;

  /// No description provided for @guardianStylesRelationshipLabelsFather.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get guardianStylesRelationshipLabelsFather;

  /// No description provided for @guardianStylesRelationshipLabelsMother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get guardianStylesRelationshipLabelsMother;

  /// No description provided for @guardianStylesRelationshipLabelsLegalGuardian.
  ///
  /// In en, this message translates to:
  /// **'Legal guardian'**
  String get guardianStylesRelationshipLabelsLegalGuardian;

  /// No description provided for @guardianStylesFilterOption.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get guardianStylesFilterOption;

  /// No description provided for @guardianStylesFilterOption2.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get guardianStylesFilterOption2;

  /// No description provided for @guardianStylesFilterOption3.
  ///
  /// In en, this message translates to:
  /// **'Legal guardian'**
  String get guardianStylesFilterOption3;

  /// No description provided for @guardianStylesStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the hospital'**
  String get guardianStylesStatusWaiting;

  /// No description provided for @guardianStylesStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get guardianStylesStatusConfirmed;

  /// No description provided for @guardianStylesStatusRefused.
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get guardianStylesStatusRefused;

  /// No description provided for @guardianStylesStatusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get guardianStylesStatusEnded;

  /// No description provided for @hospitalStylesOpeningOpen24Hours.
  ///
  /// In en, this message translates to:
  /// **'Open 24 hours'**
  String get hospitalStylesOpeningOpen24Hours;

  /// No description provided for @hospitalStylesOpeningOpenNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get hospitalStylesOpeningOpenNow;

  /// No description provided for @hospitalStylesOpeningClosingSoon.
  ///
  /// In en, this message translates to:
  /// **'Closing soon'**
  String get hospitalStylesOpeningClosingSoon;

  /// No description provided for @hospitalStylesOpeningClosedNow.
  ///
  /// In en, this message translates to:
  /// **'Closed now'**
  String get hospitalStylesOpeningClosedNow;

  /// No description provided for @hospitalStylesTypePublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get hospitalStylesTypePublic;

  /// No description provided for @hospitalStylesTypePrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get hospitalStylesTypePrivate;

  /// No description provided for @identityStylesUserTypeLabelsPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get identityStylesUserTypeLabelsPatient;

  /// No description provided for @identityStylesUserTypeLabelsDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get identityStylesUserTypeLabelsDoctor;

  /// No description provided for @identityStylesUserTypeLabelsNurse.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get identityStylesUserTypeLabelsNurse;

  /// No description provided for @identityStylesUserTypeLabelsPharmacist.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist'**
  String get identityStylesUserTypeLabelsPharmacist;

  /// No description provided for @identityStylesUserTypeLabelsAdministrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get identityStylesUserTypeLabelsAdministrator;

  /// No description provided for @identityStylesUserTypeLabelsEmployee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get identityStylesUserTypeLabelsEmployee;

  /// No description provided for @identityStylesUserTypeLabelsAccountant.
  ///
  /// In en, this message translates to:
  /// **'Accountant'**
  String get identityStylesUserTypeLabelsAccountant;

  /// No description provided for @licenceStylesLicenceStylesMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get licenceStylesLicenceStylesMissing;

  /// No description provided for @licenceStylesLicenceStylesExpired.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get licenceStylesLicenceStylesExpired;

  /// No description provided for @licenceStylesLicenceStylesExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Ends soon'**
  String get licenceStylesLicenceStylesExpiresSoon;

  /// No description provided for @licenceStylesLicenceStylesValid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get licenceStylesLicenceStylesValid;

  /// No description provided for @payrollStylesRunDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get payrollStylesRunDraft;

  /// No description provided for @payrollStylesRunApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get payrollStylesRunApproved;

  /// No description provided for @payrollStylesRunPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get payrollStylesRunPaid;

  /// No description provided for @prescriptionStylesStatusIssued.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get prescriptionStylesStatusIssued;

  /// No description provided for @prescriptionStylesStatusPartiallyCollected.
  ///
  /// In en, this message translates to:
  /// **'Partly collected'**
  String get prescriptionStylesStatusPartiallyCollected;

  /// No description provided for @prescriptionStylesStatusCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get prescriptionStylesStatusCollected;

  /// No description provided for @prescriptionStylesStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get prescriptionStylesStatusCancelled;

  /// No description provided for @statusStylesBookingRequested.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusStylesBookingRequested;

  /// No description provided for @statusStylesBookingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusStylesBookingConfirmed;

  /// No description provided for @statusStylesBookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusStylesBookingCancelled;

  /// No description provided for @statusStylesBookingRejected.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get statusStylesBookingRejected;

  /// No description provided for @statusStylesBookingExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get statusStylesBookingExpired;

  /// No description provided for @statusStylesStaffRequestRequested.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusStylesStaffRequestRequested;

  /// No description provided for @statusStylesStaffRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusStylesStaffRequestApproved;

  /// No description provided for @statusStylesStaffRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusStylesStaffRequestRejected;

  /// No description provided for @statusStylesStaffRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusStylesStaffRequestCancelled;

  /// No description provided for @statusStylesPrivacyRequestWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusStylesPrivacyRequestWaiting;

  /// No description provided for @statusStylesPrivacyRequestAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get statusStylesPrivacyRequestAnswered;

  /// No description provided for @statusStylesPrivacyRequestWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusStylesPrivacyRequestWithdrawn;

  /// No description provided for @statusStylesPrivacyOutcomeDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get statusStylesPrivacyOutcomeDone;

  /// No description provided for @statusStylesPrivacyOutcomePartly.
  ///
  /// In en, this message translates to:
  /// **'Partly done'**
  String get statusStylesPrivacyOutcomePartly;

  /// No description provided for @statusStylesPrivacyOutcomeRefused.
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get statusStylesPrivacyOutcomeRefused;

  /// No description provided for @statusStylesLeaveRequested.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusStylesLeaveRequested;

  /// No description provided for @statusStylesLeaveApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusStylesLeaveApproved;

  /// No description provided for @statusStylesLeaveRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusStylesLeaveRejected;

  /// No description provided for @statusStylesLeaveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusStylesLeaveCancelled;

  /// No description provided for @statusStylesAppointmentScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get statusStylesAppointmentScheduled;

  /// No description provided for @statusStylesAppointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusStylesAppointmentCancelled;

  /// No description provided for @statusStylesAppointmentCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get statusStylesAppointmentCheckedIn;

  /// No description provided for @statusStylesAppointmentNoShow.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get statusStylesAppointmentNoShow;

  /// No description provided for @statusStylesAppointmentInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusStylesAppointmentInProgress;

  /// No description provided for @statusStylesAppointmentCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusStylesAppointmentCompleted;

  /// No description provided for @statusStylesAppointmentNotSeen.
  ///
  /// In en, this message translates to:
  /// **'Not seen'**
  String get statusStylesAppointmentNotSeen;

  /// No description provided for @testStylesUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get testStylesUrgent;

  /// No description provided for @testStylesComparisonBelow.
  ///
  /// In en, this message translates to:
  /// **'Below the range'**
  String get testStylesComparisonBelow;

  /// No description provided for @testStylesComparisonInside.
  ///
  /// In en, this message translates to:
  /// **'Inside the range'**
  String get testStylesComparisonInside;

  /// No description provided for @testStylesComparisonAbove.
  ///
  /// In en, this message translates to:
  /// **'Above the range'**
  String get testStylesComparisonAbove;

  /// No description provided for @testStylesComparisonNotCompared.
  ///
  /// In en, this message translates to:
  /// **'Not compared'**
  String get testStylesComparisonNotCompared;

  /// No description provided for @testStylesStaffOrdered.
  ///
  /// In en, this message translates to:
  /// **'Ordered'**
  String get testStylesStaffOrdered;

  /// No description provided for @testStylesStaffStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get testStylesStaffStarted;

  /// No description provided for @testStylesStaffResulted.
  ///
  /// In en, this message translates to:
  /// **'Result sent'**
  String get testStylesStaffResulted;

  /// No description provided for @testStylesStaffStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get testStylesStaffStopped;

  /// No description provided for @testStylesStaffCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get testStylesStaffCancelled;

  /// No description provided for @testStylesWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your doctor'**
  String get testStylesWaiting;

  /// No description provided for @testStylesPatientOrdered.
  ///
  /// In en, this message translates to:
  /// **'To be done'**
  String get testStylesPatientOrdered;

  /// No description provided for @testStylesPatientStarted.
  ///
  /// In en, this message translates to:
  /// **'Being done'**
  String get testStylesPatientStarted;

  /// No description provided for @testStylesPatientStopped.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get testStylesPatientStopped;

  /// No description provided for @testStylesPatientCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get testStylesPatientCancelled;

  /// No description provided for @testStylesForStaffWaitingForReview.
  ///
  /// In en, this message translates to:
  /// **'To review'**
  String get testStylesForStaffWaitingForReview;

  /// No description provided for @testStylesForStaffCorrecting.
  ///
  /// In en, this message translates to:
  /// **'Corrected, to review'**
  String get testStylesForStaffCorrecting;

  /// No description provided for @testStylesForStaffReviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get testStylesForStaffReviewed;

  /// No description provided for @testStylesForPatientCorrecting.
  ///
  /// In en, this message translates to:
  /// **'Being corrected'**
  String get testStylesForPatientCorrecting;

  /// No description provided for @testStylesForPatientReviewed.
  ///
  /// In en, this message translates to:
  /// **'Result ready'**
  String get testStylesForPatientReviewed;

  /// No description provided for @visitStylesHistoryActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get visitStylesHistoryActive;

  /// No description provided for @visitStylesHistoryResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get visitStylesHistoryResolved;

  /// No description provided for @visitStylesHistoryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not known'**
  String get visitStylesHistoryUnknown;

  /// No description provided for @shiftRulesShiftQuickStart.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get shiftRulesShiftQuickStart;

  /// No description provided for @shiftRulesShiftQuickStart2.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get shiftRulesShiftQuickStart2;

  /// No description provided for @shiftRulesShiftQuickStart3.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get shiftRulesShiftQuickStart3;

  /// No description provided for @shiftRulesShiftQuickStart4.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get shiftRulesShiftQuickStart4;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your care, one calm timeline.'**
  String get appTagline;

  /// No description provided for @notificationSentencesBookingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your booking is confirmed'**
  String get notificationSentencesBookingConfirmed;

  /// No description provided for @notificationSentencesBookingRejected.
  ///
  /// In en, this message translates to:
  /// **'Your booking request was declined'**
  String get notificationSentencesBookingRejected;

  /// No description provided for @notificationSentencesAppointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'An appointment was cancelled'**
  String get notificationSentencesAppointmentCancelled;

  /// No description provided for @notificationSentencesVisitCancelled.
  ///
  /// In en, this message translates to:
  /// **'The hospital cancelled your visit'**
  String get notificationSentencesVisitCancelled;

  /// No description provided for @notificationSentencesVisitCancelledAsAsked.
  ///
  /// In en, this message translates to:
  /// **'Your visit was cancelled as you asked'**
  String get notificationSentencesVisitCancelledAsAsked;

  /// No description provided for @notificationSentencesPrescriptionReady.
  ///
  /// In en, this message translates to:
  /// **'You have a new prescription'**
  String get notificationSentencesPrescriptionReady;

  /// No description provided for @notificationSentencesPrescriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'A prescription was cancelled'**
  String get notificationSentencesPrescriptionCancelled;

  /// No description provided for @notificationSentencesPaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your payment was recorded'**
  String get notificationSentencesPaymentRecorded;

  /// No description provided for @notificationSentencesRefundRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your refund was recorded'**
  String get notificationSentencesRefundRecorded;

  /// No description provided for @notificationSentencesLeaveApproved.
  ///
  /// In en, this message translates to:
  /// **'Your leave request was approved'**
  String get notificationSentencesLeaveApproved;

  /// No description provided for @notificationSentencesLeaveRejected.
  ///
  /// In en, this message translates to:
  /// **'Your leave request was declined'**
  String get notificationSentencesLeaveRejected;

  /// No description provided for @notificationSentencesStaffRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Your request to HR was approved'**
  String get notificationSentencesStaffRequestApproved;

  /// No description provided for @notificationSentencesStaffRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Your request to HR was declined'**
  String get notificationSentencesStaffRequestRejected;

  /// No description provided for @notificationSentencesPayslipApproved.
  ///
  /// In en, this message translates to:
  /// **'Your payslip is approved'**
  String get notificationSentencesPayslipApproved;

  /// No description provided for @notificationSentencesChatMessage.
  ///
  /// In en, this message translates to:
  /// **'You have a new message'**
  String get notificationSentencesChatMessage;

  /// No description provided for @notificationSentencesTestResultSent.
  ///
  /// In en, this message translates to:
  /// **'A test result is ready to review'**
  String get notificationSentencesTestResultSent;

  /// No description provided for @notificationSentencesTestResultUrgent.
  ///
  /// In en, this message translates to:
  /// **'An urgent test result is ready'**
  String get notificationSentencesTestResultUrgent;

  /// No description provided for @notificationSentencesTestStopped.
  ///
  /// In en, this message translates to:
  /// **'A test could not be done'**
  String get notificationSentencesTestStopped;

  /// No description provided for @notificationSentencesTestResultReviewed.
  ///
  /// In en, this message translates to:
  /// **'A test result is ready'**
  String get notificationSentencesTestResultReviewed;

  /// No description provided for @notificationSentencesTakeoverAsked.
  ///
  /// In en, this message translates to:
  /// **'You are asked to take over a visit'**
  String get notificationSentencesTakeoverAsked;

  /// No description provided for @notificationSentencesTakeoverAccepted.
  ///
  /// In en, this message translates to:
  /// **'A colleague took over the visit'**
  String get notificationSentencesTakeoverAccepted;

  /// No description provided for @notificationSentencesTakeoverDeclined.
  ///
  /// In en, this message translates to:
  /// **'A colleague can\'t take over the visit'**
  String get notificationSentencesTakeoverDeclined;

  /// No description provided for @notificationSentencesPrivacyRequestReceived.
  ///
  /// In en, this message translates to:
  /// **'A privacy request is waiting'**
  String get notificationSentencesPrivacyRequestReceived;

  /// No description provided for @notificationSentencesPrivacyRequestDue.
  ///
  /// In en, this message translates to:
  /// **'A privacy request is due soon'**
  String get notificationSentencesPrivacyRequestDue;

  /// No description provided for @notificationSentencesPrivacyRequestAnswered.
  ///
  /// In en, this message translates to:
  /// **'Your privacy request was answered'**
  String get notificationSentencesPrivacyRequestAnswered;

  /// No description provided for @notificationSentencesGuardianshipAsked.
  ///
  /// In en, this message translates to:
  /// **'Somebody asks to look after a child'**
  String get notificationSentencesGuardianshipAsked;

  /// No description provided for @notificationSentencesGuardianshipDecided.
  ///
  /// In en, this message translates to:
  /// **'Your request for a child was answered'**
  String get notificationSentencesGuardianshipDecided;

  /// No description provided for @notificationSentencesGuardianshipEnded.
  ///
  /// In en, this message translates to:
  /// **'Your access to a child\'s care has ended'**
  String get notificationSentencesGuardianshipEnded;

  /// No description provided for @notificationSentencesChildGrowsUp.
  ///
  /// In en, this message translates to:
  /// **'A child you look after will soon manage their own care'**
  String get notificationSentencesChildGrowsUp;

  /// No description provided for @notificationSentencesLicenceExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Your licence ends soon'**
  String get notificationSentencesLicenceExpiresSoon;

  /// No description provided for @notificationSentencesLicenceExpired.
  ///
  /// In en, this message translates to:
  /// **'Your licence has ended'**
  String get notificationSentencesLicenceExpired;

  /// No description provided for @notificationSentencesStaffLicenceExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'A staff licence ends soon'**
  String get notificationSentencesStaffLicenceExpiresSoon;

  /// No description provided for @notificationSentencesStaffLicenceExpired.
  ///
  /// In en, this message translates to:
  /// **'A staff licence has ended'**
  String get notificationSentencesStaffLicenceExpired;

  /// No description provided for @serverErrorAbsenceSessionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Absence session not found.'**
  String get serverErrorAbsenceSessionNotFound;

  /// No description provided for @serverErrorAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access denied.'**
  String get serverErrorAccessDenied;

  /// No description provided for @serverErrorAccountingAlreadySetUp.
  ///
  /// In en, this message translates to:
  /// **'The books of this organization are already set up.'**
  String get serverErrorAccountingAlreadySetUp;

  /// No description provided for @serverErrorAccountingNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set up the books of this organization first.'**
  String get serverErrorAccountingNotSetUp;

  /// No description provided for @serverErrorAccountHasChildren.
  ///
  /// In en, this message translates to:
  /// **'Account has sub-accounts.'**
  String get serverErrorAccountHasChildren;

  /// No description provided for @serverErrorAccountHasTransactions.
  ///
  /// In en, this message translates to:
  /// **'Account has journal lines; archive it instead.'**
  String get serverErrorAccountHasTransactions;

  /// No description provided for @serverErrorAccountInvalidParent.
  ///
  /// In en, this message translates to:
  /// **'Parent must be a group account of the same type, without cycles.'**
  String get serverErrorAccountInvalidParent;

  /// No description provided for @serverErrorAccountMappingInvalid.
  ///
  /// In en, this message translates to:
  /// **'Mapping needs an active leaf account of the matching type.'**
  String get serverErrorAccountMappingInvalid;

  /// No description provided for @serverErrorAccountMappingMissing.
  ///
  /// In en, this message translates to:
  /// **'Map every account the automatic postings use first.'**
  String get serverErrorAccountMappingMissing;

  /// No description provided for @serverErrorAccountNotFound.
  ///
  /// In en, this message translates to:
  /// **'Account not found.'**
  String get serverErrorAccountNotFound;

  /// No description provided for @serverErrorAccountNotPostable.
  ///
  /// In en, this message translates to:
  /// **'Journal lines can only use active leaf accounts.'**
  String get serverErrorAccountNotPostable;

  /// No description provided for @serverErrorAccountNumberTaken.
  ///
  /// In en, this message translates to:
  /// **'Account number already used.'**
  String get serverErrorAccountNumberTaken;

  /// No description provided for @serverErrorAccountSystemProtected.
  ///
  /// In en, this message translates to:
  /// **'System or mapped accounts cannot be deleted or archived.'**
  String get serverErrorAccountSystemProtected;

  /// No description provided for @serverErrorAppointmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Appointment not found.'**
  String get serverErrorAppointmentNotFound;

  /// No description provided for @serverErrorArabicNameExists.
  ///
  /// In en, this message translates to:
  /// **'Another entry has this Arabic name.'**
  String get serverErrorArabicNameExists;

  /// No description provided for @serverErrorArabicNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Write the name with Arabic letters, up to 200 characters.'**
  String get serverErrorArabicNameInvalid;

  /// No description provided for @serverErrorArabicNameTargetNotFound.
  ///
  /// In en, this message translates to:
  /// **'This entry was not found.'**
  String get serverErrorArabicNameTargetNotFound;

  /// No description provided for @serverErrorAssignmentCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Assignment code exists.'**
  String get serverErrorAssignmentCodeExists;

  /// No description provided for @serverErrorAssignmentDepartmentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Assignment department invalid.'**
  String get serverErrorAssignmentDepartmentInvalid;

  /// No description provided for @serverErrorAssignmentHospitalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Assignment hospital invalid.'**
  String get serverErrorAssignmentHospitalInvalid;

  /// No description provided for @serverErrorAssignmentIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Assignment interval invalid.'**
  String get serverErrorAssignmentIntervalInvalid;

  /// No description provided for @serverErrorAssignmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Assignment not found.'**
  String get serverErrorAssignmentNotFound;

  /// No description provided for @serverErrorAssignmentOutsideEmployment.
  ///
  /// In en, this message translates to:
  /// **'Assignment outside employment.'**
  String get serverErrorAssignmentOutsideEmployment;

  /// No description provided for @serverErrorAssignmentOverlap.
  ///
  /// In en, this message translates to:
  /// **'Assignment overlap.'**
  String get serverErrorAssignmentOverlap;

  /// No description provided for @serverErrorAssignmentPositionInvalidOrCredentialRequired.
  ///
  /// In en, this message translates to:
  /// **'Assignment position invalid or credential required.'**
  String get serverErrorAssignmentPositionInvalidOrCredentialRequired;

  /// No description provided for @serverErrorAssignmentStillActive.
  ///
  /// In en, this message translates to:
  /// **'Only an ended assignment can be linked again.'**
  String get serverErrorAssignmentStillActive;

  /// No description provided for @serverErrorAttendanceDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a day up to today, within the last year.'**
  String get serverErrorAttendanceDateInvalid;

  /// No description provided for @serverErrorAuthenticationRequired.
  ///
  /// In en, this message translates to:
  /// **'Authentication required.'**
  String get serverErrorAuthenticationRequired;

  /// No description provided for @serverErrorBookingNotFound.
  ///
  /// In en, this message translates to:
  /// **'Booking not found.'**
  String get serverErrorBookingNotFound;

  /// No description provided for @serverErrorCareTeamExists.
  ///
  /// In en, this message translates to:
  /// **'Clinician already assigned to patient.'**
  String get serverErrorCareTeamExists;

  /// No description provided for @serverErrorCareTeamNotFound.
  ///
  /// In en, this message translates to:
  /// **'Assignment not found.'**
  String get serverErrorCareTeamNotFound;

  /// No description provided for @serverErrorChargeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Charge not found.'**
  String get serverErrorChargeNotFound;

  /// No description provided for @serverErrorChargeNotPayable.
  ///
  /// In en, this message translates to:
  /// **'This charge has nothing left to pay.'**
  String get serverErrorChargeNotPayable;

  /// No description provided for @serverErrorChatCrossHospital.
  ///
  /// In en, this message translates to:
  /// **'Chat never crosses Hospitals: this person does not belong to this Hospital.'**
  String get serverErrorChatCrossHospital;

  /// No description provided for @serverErrorChatIdempotencyConflict.
  ///
  /// In en, this message translates to:
  /// **'This message key was already used for a different message.'**
  String get serverErrorChatIdempotencyConflict;

  /// No description provided for @serverErrorChatMessageEmpty.
  ///
  /// In en, this message translates to:
  /// **'A message needs text or an attachment.'**
  String get serverErrorChatMessageEmpty;

  /// No description provided for @serverErrorChatMessageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Message not found.'**
  String get serverErrorChatMessageNotFound;

  /// No description provided for @serverErrorChatNotFound.
  ///
  /// In en, this message translates to:
  /// **'Conversation not found.'**
  String get serverErrorChatNotFound;

  /// No description provided for @serverErrorChatNotSender.
  ///
  /// In en, this message translates to:
  /// **'Only the sender may change this message.'**
  String get serverErrorChatNotSender;

  /// No description provided for @serverErrorChatPartnerNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You cannot start a conversation with this person.'**
  String get serverErrorChatPartnerNotAllowed;

  /// No description provided for @serverErrorChatReactionInvalid.
  ///
  /// In en, this message translates to:
  /// **'This reaction is not offered.'**
  String get serverErrorChatReactionInvalid;

  /// No description provided for @serverErrorChatSupportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Patient support is not available at this Hospital.'**
  String get serverErrorChatSupportUnavailable;

  /// No description provided for @serverErrorCityCodeExists.
  ///
  /// In en, this message translates to:
  /// **'City code already exists.'**
  String get serverErrorCityCodeExists;

  /// No description provided for @serverErrorCityNotFound.
  ///
  /// In en, this message translates to:
  /// **'City not found.'**
  String get serverErrorCityNotFound;

  /// No description provided for @serverErrorClosureExists.
  ///
  /// In en, this message translates to:
  /// **'This hospital is already closed on that day.'**
  String get serverErrorClosureExists;

  /// No description provided for @serverErrorClosureInvalid.
  ///
  /// In en, this message translates to:
  /// **'A closure is today or later, and its referral is another active hospital of the organization.'**
  String get serverErrorClosureInvalid;

  /// No description provided for @serverErrorClosureNotFound.
  ///
  /// In en, this message translates to:
  /// **'Closure not found.'**
  String get serverErrorClosureNotFound;

  /// No description provided for @serverErrorCompanyInactive.
  ///
  /// In en, this message translates to:
  /// **'Company inactive.'**
  String get serverErrorCompanyInactive;

  /// No description provided for @serverErrorCompanyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Company not found.'**
  String get serverErrorCompanyNotFound;

  /// No description provided for @serverErrorConfirmedBookingWithoutAppointment.
  ///
  /// In en, this message translates to:
  /// **'Confirmed booking has no appointment.'**
  String get serverErrorConfirmedBookingWithoutAppointment;

  /// No description provided for @serverErrorCountryCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Country code already exists.'**
  String get serverErrorCountryCodeExists;

  /// No description provided for @serverErrorCountryInactive.
  ///
  /// In en, this message translates to:
  /// **'Country is not active.'**
  String get serverErrorCountryInactive;

  /// No description provided for @serverErrorCountryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Country not found.'**
  String get serverErrorCountryNotFound;

  /// No description provided for @serverErrorCountryProviderInvalid.
  ///
  /// In en, this message translates to:
  /// **'The country provider sent data CareTrack cannot use; nothing was changed.'**
  String get serverErrorCountryProviderInvalid;

  /// No description provided for @serverErrorCountryProviderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The country provider is not configured or not reachable; nothing was changed.'**
  String get serverErrorCountryProviderUnavailable;

  /// No description provided for @serverErrorCoverageCityExists.
  ///
  /// In en, this message translates to:
  /// **'City already covered.'**
  String get serverErrorCoverageCityExists;

  /// No description provided for @serverErrorCoverageCityNotFound.
  ///
  /// In en, this message translates to:
  /// **'Covered city not found.'**
  String get serverErrorCoverageCityNotFound;

  /// No description provided for @serverErrorCoverageCountryMismatch.
  ///
  /// In en, this message translates to:
  /// **'Covered city must be in the hospital country.'**
  String get serverErrorCoverageCountryMismatch;

  /// No description provided for @serverErrorCoverageIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Coverage must fit a future part of the clinician shift.'**
  String get serverErrorCoverageIntervalInvalid;

  /// No description provided for @serverErrorCoverageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Coverage not found.'**
  String get serverErrorCoverageNotFound;

  /// No description provided for @serverErrorCoverageOverlap.
  ///
  /// In en, this message translates to:
  /// **'Room or clinician is already covered in this interval.'**
  String get serverErrorCoverageOverlap;

  /// No description provided for @serverErrorCprExists.
  ///
  /// In en, this message translates to:
  /// **'User identifier already exists.'**
  String get serverErrorCprExists;

  /// No description provided for @serverErrorCprInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid CPR format.'**
  String get serverErrorCprInvalid;

  /// No description provided for @serverErrorDataConflict.
  ///
  /// In en, this message translates to:
  /// **'The requested change conflicts with existing data.'**
  String get serverErrorDataConflict;

  /// No description provided for @serverErrorDepartmentCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Department code exists.'**
  String get serverErrorDepartmentCodeExists;

  /// No description provided for @serverErrorDepartmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Department not found.'**
  String get serverErrorDepartmentNotFound;

  /// No description provided for @serverErrorDepartmentParentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Parent must be an active department in this Hospital.'**
  String get serverErrorDepartmentParentInvalid;

  /// No description provided for @serverErrorDispenseNotFound.
  ///
  /// In en, this message translates to:
  /// **'Dispense not found.'**
  String get serverErrorDispenseNotFound;

  /// No description provided for @serverErrorEmployeeNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'Link the person to a position at this Hospital first.'**
  String get serverErrorEmployeeNotAssigned;

  /// No description provided for @serverErrorEmployeeTypeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Patients are not linked to positions.'**
  String get serverErrorEmployeeTypeInvalid;

  /// No description provided for @serverErrorEmploymentCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Employment code exists.'**
  String get serverErrorEmploymentCodeExists;

  /// No description provided for @serverErrorEmploymentDatesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Employment dates invalid.'**
  String get serverErrorEmploymentDatesInvalid;

  /// No description provided for @serverErrorEmploymentInactive.
  ///
  /// In en, this message translates to:
  /// **'Employment inactive.'**
  String get serverErrorEmploymentInactive;

  /// No description provided for @serverErrorEmploymentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Employment not found.'**
  String get serverErrorEmploymentNotFound;

  /// No description provided for @serverErrorEmploymentOverlap.
  ///
  /// In en, this message translates to:
  /// **'Employment overlap.'**
  String get serverErrorEmploymentOverlap;

  /// No description provided for @serverErrorEnrollmentExists.
  ///
  /// In en, this message translates to:
  /// **'You are already registered as a patient at this hospital.'**
  String get serverErrorEnrollmentExists;

  /// No description provided for @serverErrorFamilyHistoryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid family history entry.'**
  String get serverErrorFamilyHistoryInvalid;

  /// No description provided for @serverErrorFilterInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid search.'**
  String get serverErrorFilterInvalid;

  /// No description provided for @serverErrorFiscalLaterPeriodClosed.
  ///
  /// In en, this message translates to:
  /// **'A later period is closed; reopen it first.'**
  String get serverErrorFiscalLaterPeriodClosed;

  /// No description provided for @serverErrorFiscalPeriodClosed.
  ///
  /// In en, this message translates to:
  /// **'The fiscal period for this date is closed.'**
  String get serverErrorFiscalPeriodClosed;

  /// No description provided for @serverErrorFiscalPeriodHasDrafts.
  ///
  /// In en, this message translates to:
  /// **'Post or delete the draft entries of this period first.'**
  String get serverErrorFiscalPeriodHasDrafts;

  /// No description provided for @serverErrorFiscalPeriodLocked.
  ///
  /// In en, this message translates to:
  /// **'The fiscal period is locked.'**
  String get serverErrorFiscalPeriodLocked;

  /// No description provided for @serverErrorFiscalPeriodMissing.
  ///
  /// In en, this message translates to:
  /// **'No fiscal period covers this date.'**
  String get serverErrorFiscalPeriodMissing;

  /// No description provided for @serverErrorFiscalPeriodNotFound.
  ///
  /// In en, this message translates to:
  /// **'Fiscal period not found.'**
  String get serverErrorFiscalPeriodNotFound;

  /// No description provided for @serverErrorFiscalPreviousPeriodOpen.
  ///
  /// In en, this message translates to:
  /// **'Close the earlier periods first.'**
  String get serverErrorFiscalPreviousPeriodOpen;

  /// No description provided for @serverErrorFiscalStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This fiscal status change is not allowed.'**
  String get serverErrorFiscalStateInvalid;

  /// No description provided for @serverErrorFiscalYearInvalid.
  ///
  /// In en, this message translates to:
  /// **'A fiscal year runs from the first day of a month for 1 to 12 whole months.'**
  String get serverErrorFiscalYearInvalid;

  /// No description provided for @serverErrorFiscalYearNotFound.
  ///
  /// In en, this message translates to:
  /// **'Fiscal year not found.'**
  String get serverErrorFiscalYearNotFound;

  /// No description provided for @serverErrorFiscalYearOverlap.
  ///
  /// In en, this message translates to:
  /// **'Fiscal years cannot overlap.'**
  String get serverErrorFiscalYearOverlap;

  /// No description provided for @serverErrorHospitalCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Hospital code already exists.'**
  String get serverErrorHospitalCodeExists;

  /// No description provided for @serverErrorHospitalCountryRequired.
  ///
  /// In en, this message translates to:
  /// **'Hospital country required.'**
  String get serverErrorHospitalCountryRequired;

  /// No description provided for @serverErrorHospitalLocationMismatch.
  ///
  /// In en, this message translates to:
  /// **'Hospital location must match selected country and city.'**
  String get serverErrorHospitalLocationMismatch;

  /// No description provided for @serverErrorIdentitySubjectExists.
  ///
  /// In en, this message translates to:
  /// **'User identifier already exists.'**
  String get serverErrorIdentitySubjectExists;

  /// No description provided for @serverErrorInternalError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get serverErrorInternalError;

  /// No description provided for @serverErrorJournalAlreadyReversed.
  ///
  /// In en, this message translates to:
  /// **'Journal entry already reversed.'**
  String get serverErrorJournalAlreadyReversed;

  /// No description provided for @serverErrorJournalEntryNotEditable.
  ///
  /// In en, this message translates to:
  /// **'Only manual drafts can be changed.'**
  String get serverErrorJournalEntryNotEditable;

  /// No description provided for @serverErrorJournalEntryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Journal entry not found.'**
  String get serverErrorJournalEntryNotFound;

  /// No description provided for @serverErrorJournalLineInvalid.
  ///
  /// In en, this message translates to:
  /// **'An entry needs at least two lines, each with an amount on exactly one side.'**
  String get serverErrorJournalLineInvalid;

  /// No description provided for @serverErrorJournalReversalNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only posted manual entries can be reversed.'**
  String get serverErrorJournalReversalNotAllowed;

  /// No description provided for @serverErrorJournalSelfPost.
  ///
  /// In en, this message translates to:
  /// **'Another accountant must post an entry above the self-post limit.'**
  String get serverErrorJournalSelfPost;

  /// No description provided for @serverErrorJournalUnbalanced.
  ///
  /// In en, this message translates to:
  /// **'Debits and credits must be equal and not zero.'**
  String get serverErrorJournalUnbalanced;

  /// No description provided for @serverErrorLastAdminRequired.
  ///
  /// In en, this message translates to:
  /// **'Cannot remove the last active platform administrator.'**
  String get serverErrorLastAdminRequired;

  /// No description provided for @serverErrorLeaveNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Say why the request is rejected.'**
  String get serverErrorLeaveNoteRequired;

  /// No description provided for @serverErrorLeaveNotFound.
  ///
  /// In en, this message translates to:
  /// **'Leave request not found.'**
  String get serverErrorLeaveNotFound;

  /// No description provided for @serverErrorLeaveTypeNameTaken.
  ///
  /// In en, this message translates to:
  /// **'Another leave type has this name.'**
  String get serverErrorLeaveTypeNameTaken;

  /// No description provided for @serverErrorLeaveTypeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Leave type not found.'**
  String get serverErrorLeaveTypeNotFound;

  /// No description provided for @serverErrorManagerInvalid.
  ///
  /// In en, this message translates to:
  /// **'The manager must work in this department or a department above it.'**
  String get serverErrorManagerInvalid;

  /// No description provided for @serverErrorManagerLoop.
  ///
  /// In en, this message translates to:
  /// **'This would make someone their own manager.'**
  String get serverErrorManagerLoop;

  /// No description provided for @serverErrorManagerNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'The manager must be linked to a position at this Hospital.'**
  String get serverErrorManagerNotAssigned;

  /// No description provided for @serverErrorManagerSelf.
  ///
  /// In en, this message translates to:
  /// **'A person cannot be their own manager.'**
  String get serverErrorManagerSelf;

  /// No description provided for @serverErrorMediaReadFailed.
  ///
  /// In en, this message translates to:
  /// **'File could not be read.'**
  String get serverErrorMediaReadFailed;

  /// No description provided for @serverErrorMediaStoreFailed.
  ///
  /// In en, this message translates to:
  /// **'File could not be stored.'**
  String get serverErrorMediaStoreFailed;

  /// No description provided for @serverErrorMediaTypeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Unsupported media type.'**
  String get serverErrorMediaTypeUnsupported;

  /// No description provided for @serverErrorMedicalHistoryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid medical history entry.'**
  String get serverErrorMedicalHistoryInvalid;

  /// No description provided for @serverErrorMedicineCountryScopeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Medicine country scope invalid.'**
  String get serverErrorMedicineCountryScopeInvalid;

  /// No description provided for @serverErrorMedicineNotFound.
  ///
  /// In en, this message translates to:
  /// **'Medicine not found.'**
  String get serverErrorMedicineNotFound;

  /// No description provided for @serverErrorMethodNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Method not allowed.'**
  String get serverErrorMethodNotAllowed;

  /// No description provided for @serverErrorNationalityCountryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid nationality country.'**
  String get serverErrorNationalityCountryInvalid;

  /// No description provided for @serverErrorNotificationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Notification not found.'**
  String get serverErrorNotificationNotFound;

  /// No description provided for @serverErrorNotificationPreferencesInvalid.
  ///
  /// In en, this message translates to:
  /// **'List each notification type once.'**
  String get serverErrorNotificationPreferencesInvalid;

  /// No description provided for @serverErrorNotificationQuietHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours need a start and a different end.'**
  String get serverErrorNotificationQuietHoursInvalid;

  /// No description provided for @serverErrorNotAcceptable.
  ///
  /// In en, this message translates to:
  /// **'Response type not acceptable.'**
  String get serverErrorNotAcceptable;

  /// No description provided for @serverErrorOpeningHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Opening periods cannot overlap or be empty.'**
  String get serverErrorOpeningHoursInvalid;

  /// No description provided for @serverErrorOrganizationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Organization not found.'**
  String get serverErrorOrganizationNotFound;

  /// No description provided for @serverErrorPageInvalid.
  ///
  /// In en, this message translates to:
  /// **'Page must be nonnegative and size between 1 and 100.'**
  String get serverErrorPageInvalid;

  /// No description provided for @serverErrorPatientEnrollmentRequired.
  ///
  /// In en, this message translates to:
  /// **'Patient role requires an active Hospital enrollment.'**
  String get serverErrorPatientEnrollmentRequired;

  /// No description provided for @serverErrorPatientHospitalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Hospital enrollment is for patients.'**
  String get serverErrorPatientHospitalInvalid;

  /// No description provided for @serverErrorPatientHospitalRequired.
  ///
  /// In en, this message translates to:
  /// **'Patient hospital is required.'**
  String get serverErrorPatientHospitalRequired;

  /// No description provided for @serverErrorPatientNotFound.
  ///
  /// In en, this message translates to:
  /// **'Patient not found in hospital.'**
  String get serverErrorPatientNotFound;

  /// No description provided for @serverErrorPatientTimeTaken.
  ///
  /// In en, this message translates to:
  /// **'You already have a visit or a shift at that time, at this or another hospital.'**
  String get serverErrorPatientTimeTaken;

  /// No description provided for @serverErrorPaymentExceedsOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Payment is more than the charge still owes.'**
  String get serverErrorPaymentExceedsOutstanding;

  /// No description provided for @serverErrorPaymentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Payment not found.'**
  String get serverErrorPaymentNotFound;

  /// No description provided for @serverErrorPayrollAdjustmentInvalid.
  ///
  /// In en, this message translates to:
  /// **'An adjustment needs a label and an amount other than zero.'**
  String get serverErrorPayrollAdjustmentInvalid;

  /// No description provided for @serverErrorPayrollPeriodInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose this month or a past one.'**
  String get serverErrorPayrollPeriodInvalid;

  /// No description provided for @serverErrorPayrollRunExists.
  ///
  /// In en, this message translates to:
  /// **'This hospital already has a payroll run for that month.'**
  String get serverErrorPayrollRunExists;

  /// No description provided for @serverErrorPayrollRunNotFound.
  ///
  /// In en, this message translates to:
  /// **'Payroll run not found.'**
  String get serverErrorPayrollRunNotFound;

  /// No description provided for @serverErrorPayrollStateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This payroll run can no longer be changed this way.'**
  String get serverErrorPayrollStateInvalid;

  /// No description provided for @serverErrorPayslipNotFound.
  ///
  /// In en, this message translates to:
  /// **'Payslip not found.'**
  String get serverErrorPayslipNotFound;

  /// No description provided for @serverErrorPharmacyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy not found.'**
  String get serverErrorPharmacyNotFound;

  /// No description provided for @serverErrorPickupNotFound.
  ///
  /// In en, this message translates to:
  /// **'Pickup not found.'**
  String get serverErrorPickupNotFound;

  /// No description provided for @serverErrorPositionCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Position code exists.'**
  String get serverErrorPositionCodeExists;

  /// No description provided for @serverErrorPositionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Position not found.'**
  String get serverErrorPositionNotFound;

  /// No description provided for @serverErrorPrescriptionItemNotFound.
  ///
  /// In en, this message translates to:
  /// **'Prescription item not found.'**
  String get serverErrorPrescriptionItemNotFound;

  /// No description provided for @serverErrorPrescriptionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Prescription not found.'**
  String get serverErrorPrescriptionNotFound;

  /// No description provided for @serverErrorPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'A medicine price names an active medicine of this hospital; a consultation price names none.'**
  String get serverErrorPriceInvalid;

  /// No description provided for @serverErrorPrivacyRequestNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy request not found.'**
  String get serverErrorPrivacyRequestNotFound;

  /// No description provided for @serverErrorPrivacyRequestOwn.
  ///
  /// In en, this message translates to:
  /// **'A colleague has to answer your own request.'**
  String get serverErrorPrivacyRequestOwn;

  /// No description provided for @serverErrorReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason required.'**
  String get serverErrorReasonRequired;

  /// No description provided for @serverErrorReceiptNotFound.
  ///
  /// In en, this message translates to:
  /// **'Receipt not found.'**
  String get serverErrorReceiptNotFound;

  /// No description provided for @serverErrorRefundExceedsPayment.
  ///
  /// In en, this message translates to:
  /// **'Refund is more than the payment has left to refund.'**
  String get serverErrorRefundExceedsPayment;

  /// No description provided for @serverErrorReportRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a date range of at most 24 months.'**
  String get serverErrorReportRangeInvalid;

  /// No description provided for @serverErrorRequestInvalid.
  ///
  /// In en, this message translates to:
  /// **'Request parameters or body are invalid.'**
  String get serverErrorRequestInvalid;

  /// No description provided for @serverErrorResidenceCountryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid residence country.'**
  String get serverErrorResidenceCountryInvalid;

  /// No description provided for @serverErrorRoleAlreadyGranted.
  ///
  /// In en, this message translates to:
  /// **'Role is already assigned at this scope.'**
  String get serverErrorRoleAlreadyGranted;

  /// No description provided for @serverErrorRoleGrantFromPosition.
  ///
  /// In en, this message translates to:
  /// **'This role came with a position; unlink the position instead.'**
  String get serverErrorRoleGrantFromPosition;

  /// No description provided for @serverErrorRoleGrantNotFound.
  ///
  /// In en, this message translates to:
  /// **'Role grant not found.'**
  String get serverErrorRoleGrantNotFound;

  /// No description provided for @serverErrorRoleNotAssignable.
  ///
  /// In en, this message translates to:
  /// **'The patient and administrator roles cannot come with a position.'**
  String get serverErrorRoleNotAssignable;

  /// No description provided for @serverErrorRoleNotFound.
  ///
  /// In en, this message translates to:
  /// **'Role not found.'**
  String get serverErrorRoleNotFound;

  /// No description provided for @serverErrorRoleScopeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Platform admin requires an administrator and Organization scope.'**
  String get serverErrorRoleScopeInvalid;

  /// No description provided for @serverErrorRoomCodeExists.
  ///
  /// In en, this message translates to:
  /// **'Room code already exists.'**
  String get serverErrorRoomCodeExists;

  /// No description provided for @serverErrorRoomNotFound.
  ///
  /// In en, this message translates to:
  /// **'Room not found.'**
  String get serverErrorRoomNotFound;

  /// No description provided for @serverErrorRouteNotFound.
  ///
  /// In en, this message translates to:
  /// **'Route not found.'**
  String get serverErrorRouteNotFound;

  /// No description provided for @serverErrorSalaryEmployeeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Salaries are for people employed and placed at your hospitals.'**
  String get serverErrorSalaryEmployeeInvalid;

  /// No description provided for @serverErrorSickNoteDatesInvalid.
  ///
  /// In en, this message translates to:
  /// **'A sick leave needs a first and last day of rest, from the visit day, at most 30 days.'**
  String get serverErrorSickNoteDatesInvalid;

  /// No description provided for @serverErrorSortUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Unsupported sort.'**
  String get serverErrorSortUnsupported;

  /// No description provided for @serverErrorStaffRequestNotFound.
  ///
  /// In en, this message translates to:
  /// **'Staff request not found.'**
  String get serverErrorStaffRequestNotFound;

  /// No description provided for @serverErrorStockLotNotFound.
  ///
  /// In en, this message translates to:
  /// **'Stock lot not found.'**
  String get serverErrorStockLotNotFound;

  /// No description provided for @serverErrorSuccessorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Incoming clinician must differ from current clinician.'**
  String get serverErrorSuccessorInvalid;

  /// No description provided for @serverErrorSupplierNotFound.
  ///
  /// In en, this message translates to:
  /// **'Supplier not found.'**
  String get serverErrorSupplierNotFound;

  /// No description provided for @serverErrorTemplateNotFound.
  ///
  /// In en, this message translates to:
  /// **'Template not found.'**
  String get serverErrorTemplateNotFound;

  /// No description provided for @serverErrorTemplateReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Ready-made templates cannot be changed; copy it first.'**
  String get serverErrorTemplateReadOnly;

  /// No description provided for @serverErrorTimeZoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid time zone.'**
  String get serverErrorTimeZoneInvalid;

  /// No description provided for @serverErrorTreatmentTypeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Treatment type not found in hospital.'**
  String get serverErrorTreatmentTypeNotFound;

  /// No description provided for @serverErrorUserNotActive.
  ///
  /// In en, this message translates to:
  /// **'User account must be active.'**
  String get serverErrorUserNotActive;

  /// No description provided for @serverErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get serverErrorUserNotFound;

  /// No description provided for @serverErrorValidationFailed.
  ///
  /// In en, this message translates to:
  /// **'Request validation failed.'**
  String get serverErrorValidationFailed;

  /// No description provided for @serverErrorWorkScheduleInvalid.
  ///
  /// In en, this message translates to:
  /// **'The working day must end after it starts.'**
  String get serverErrorWorkScheduleInvalid;

  /// No description provided for @serverErrorWrittenDocumentNeedsVisit.
  ///
  /// In en, this message translates to:
  /// **'Documents can be written once the patient has arrived.'**
  String get serverErrorWrittenDocumentNeedsVisit;

  /// No description provided for @serverErrorWrittenDocumentNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only the visit\'s clinician can write this document.'**
  String get serverErrorWrittenDocumentNotAllowed;

  /// No description provided for @serverErrorWrittenDocumentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Document not found.'**
  String get serverErrorWrittenDocumentNotFound;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
