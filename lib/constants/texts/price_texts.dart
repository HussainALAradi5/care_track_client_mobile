import '../../l10n/texts.dart';
import '../../utilities/text/isolate.dart';

/// What a consultation costs, on hospital cards and while booking. Every price is in Bahraini dinars.
class PriceTexts {
  const PriceTexts._();

  static String get notSet => texts.priceNotSet;
  static String get freeConsultation => texts.priceFreeConsultation;
  static String consultation(String amount) => texts.priceConsultation(isolate(amount));
  static String get free => texts.priceFree;
  static String paidThere(String amount) => texts.pricePaidThere(isolate(amount));
}
