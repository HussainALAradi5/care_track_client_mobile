import '../../constants/texts/price_texts.dart';
import '../accounting/money_format.dart';

/// "Free consultation", "Consultation 12.000 BHD", or that a private hospital has no price yet.
String consultationLabel(double? price) => switch (price) {
  null => PriceTexts.notSet,
  0.0 => PriceTexts.freeConsultation,
  _ => PriceTexts.consultation(formatMoney(price)),
};

/// "Free", or "12.000 BHD, paid at the hospital".
String priceToPay(double price) => price == 0 ? PriceTexts.free : PriceTexts.paidThere(formatMoney(price));
