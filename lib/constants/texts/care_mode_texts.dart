import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the Work / My care switch and of registering at a hospital.
class CareModeTexts {
  const CareModeTexts._();

  static String get label => texts.careModeLabel;
  static String get work => texts.careModeWork;
  static String get care => texts.careModeCare;
  static String get register => texts.careModeRegister;
  static String get registered => texts.careModeRegistered;
  static String done(String hospital) => texts.careModeDone(isolate(hospital));
  static String get findHospitals => texts.careModeFindHospitals;
  static String get backToApp => texts.careModeBackToApp;
  static String get hospitals => texts.careModeHospitals;
  static String get noResidence => texts.careModeNoResidence;
  static String get noResidenceHint => texts.careModeNoResidenceHint;
}
