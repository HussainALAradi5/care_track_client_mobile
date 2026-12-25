import '../../enums/billing/chargeable_type.dart';
import '../../enums/billing/payment_method.dart';
import '../../l10n/texts.dart';
import '../../utilities/text/isolate.dart';

/// Text of the patient's payments and receipts.
class PaymentTexts {
  const PaymentTexts._();

  static String get title => texts.paymentTitle;
  static String get subtitle => texts.paymentSubtitle;
  static String get toPay => texts.paymentToPay;
  static String get where => texts.paymentWhere;
  static String get nothing => texts.paymentNothing;
  static String get receipts => texts.paymentReceipts;
  static String get noReceipts => texts.paymentNoReceipts;
  static String get noReceiptsHint => texts.paymentNoReceiptsHint;
  static String get receipt => texts.paymentReceipt;
  static String get patient => texts.paymentPatient;
  static String get date => texts.paymentDate;
  static String get method => texts.paymentMethod;
  static String get reference => texts.paymentReference;
  static String get takenBy => texts.paymentTakenBy;
  static String get total => texts.paymentTotal;
  static String get givenBack => texts.paymentGivenBack;
  static String get stillOpen => texts.paymentStillOpen;
  static String get cancelled => texts.paymentCancelled;
  static String get cancelledNote => texts.paymentCancelledNote;
  static String get refunded => texts.paymentRefunded;

  static String open(int count) => texts.paymentOpen(count);
  static String amount(String amount) => texts.paymentAmount(isolate(amount));
  static String leftOf(String left, String all) => texts.paymentLeftOf(isolate(left), isolate(all));

  static String charge(ChargeableType type) => switch (type) {
    ChargeableType.consultation => texts.paymentConsultation,
    ChargeableType.medicine => texts.paymentMedicine,
  };

  static String methodName(PaymentMethod method) => switch (method) {
    PaymentMethod.cash => texts.paymentCash,
    PaymentMethod.card => texts.paymentCard,
    PaymentMethod.bankTransfer => texts.paymentBankTransfer,
  };
}
