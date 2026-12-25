import '../../enums/billing/payment_method.dart';
import 'receipt_line.dart';

/// What the patient paid at once at a hospital's desk, in BHD.
class Receipt {
  const Receipt({
    required this.id,
    required this.number,
    required this.hospitalName,
    required this.hospitalAddress,
    required this.hospitalCity,
    required this.timeZone,
    required this.utcOffsetMinutes,
    required this.patientName,
    required this.amount,
    required this.refundedAmount,
    required this.method,
    required this.takenByName,
    required this.paidAt,
    required this.lines,
    this.reference,
    this.cancelledAt,
  });

  final String id;
  final String number;
  final String hospitalName;
  final String hospitalAddress;
  final String hospitalCity;
  final String timeZone;
  final int utcOffsetMinutes;
  final String patientName;
  final num amount;
  final num refundedAmount;
  final PaymentMethod method;
  final String? reference;
  final String takenByName;
  final DateTime paidAt;
  final DateTime? cancelledAt;
  final List<ReceiptLine> lines;

  bool get isCancelled => cancelledAt != null;

  factory Receipt.fromJson(Map<String, dynamic> json) => Receipt(
    id: json['id'] as String,
    number: json['number'] as String,
    hospitalName: json['hospitalName'] as String,
    hospitalAddress: json['hospitalAddress'] as String,
    hospitalCity: json['hospitalCity'] as String,
    timeZone: json['timeZone'] as String,
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num).toInt(),
    patientName: json['patientName'] as String,
    amount: json['amount'] as num,
    refundedAmount: json['refundedAmount'] as num,
    method: PaymentMethod.fromWire(json['method'] as String),
    reference: json['reference'] as String?,
    takenByName: json['takenByName'] as String,
    paidAt: DateTime.parse(json['paidAt'] as String),
    cancelledAt: json['cancelledAt'] == null ? null : DateTime.parse(json['cancelledAt'] as String),
    lines: [for (final line in json['lines'] as List) ReceiptLine.fromJson(line as Map<String, dynamic>)],
  );
}
