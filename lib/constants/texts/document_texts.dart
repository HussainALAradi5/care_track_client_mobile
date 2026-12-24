import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the document screens: the patient's documents and the clinician's visits.
class DocumentTexts {
  const DocumentTexts._();

  static String get navDocuments => texts.documentNavDocuments;
  static String get navVisits => texts.documentNavVisits;

  static String get myDocumentsTitle => texts.documentMyDocumentsTitle;
  static String get myDocumentsSubtitle => texts.documentMyDocumentsSubtitle;
  static String get myDocumentsEmpty => texts.documentMyDocumentsEmpty;
  static String get myDocumentsEmptyHint => texts.documentMyDocumentsEmptyHint;
  static String issuedBy(String name) => texts.documentIssuedBy(isolate(name));

  static String get visitsTitle => texts.documentVisitsTitle;
  static String get visitsSubtitle => texts.documentVisitsSubtitle;
  static String get visitsEmpty => texts.documentVisitsEmpty;
  static String get visitsEmptyHint => texts.documentVisitsEmptyHint;
  static String get visitDocuments => texts.documentVisitDocuments;
  static String get noDocuments => texts.documentNoDocuments;
  static String get notArrived => texts.documentNotArrived;

  static const sickLeaveKind = 'SICK_LEAVE';
  static String restLine(String from, String to) => texts.documentRestLine(isolate(from), isolate(to));
  static String get useForLeave => texts.documentUseForLeave;
  static String get useForLeaveHint => texts.documentUseForLeaveHint;

  static Map<String, String> get kinds => {
    'SICK_LEAVE': texts.documentKindsSickLeave,
    'MEDICAL_REPORT': texts.documentKindsMedicalReport,
    'ATTENDANCE_CERTIFICATE': texts.documentKindsAttendanceCertificate,
    'FITNESS_CERTIFICATE': texts.documentKindsFitnessCertificate,
    'REFERRAL_NOTE': texts.documentKindsReferralNote,
    'GENERAL_LETTER': texts.documentKindsGeneralLetter,
  };
}
