import '../../enums/billing/chargeable_type.dart';

/// One charge on a receipt, in BHD.
class ReceiptLine {
  const ReceiptLine({
    required this.type,
    required this.chargedAt,
    required this.chargeAmount,
    required this.amount,
    required this.outstanding,
  });

  final ChargeableType type;
  final DateTime chargedAt;
  final num chargeAmount;

  /// What the receipt paid of it.
  final num amount;

  /// What is still to pay today.
  final num outstanding;

  factory ReceiptLine.fromJson(Map<String, dynamic> json) => ReceiptLine(
    type: ChargeableType.fromWire(json['chargeableType'] as String),
    chargedAt: DateTime.parse(json['chargedAt'] as String),
    chargeAmount: json['chargeAmount'] as num,
    amount: json['amount'] as num,
    outstanding: json['outstanding'] as num,
  );
}
