/// Server PaymentMethod: how money was paid at the desk.
enum PaymentMethod {
  cash('CASH'),
  card('CARD'),
  bankTransfer('BANK_TRANSFER');

  const PaymentMethod(this.wire);
  final String wire;

  static PaymentMethod fromWire(String value) => values.firstWhere((m) => m.wire == value);
}
