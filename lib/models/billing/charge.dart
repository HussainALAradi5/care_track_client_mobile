import '../../enums/billing/chargeable_type.dart';

/// What a visit or a medicine costs the patient, and what is still to pay, in BHD.
class Charge {
  const Charge({
    required this.id,
    required this.hospitalName,
    required this.utcOffsetMinutes,
    required this.type,
    required this.amount,
    required this.outstanding,
    required this.createdAt,
  });

  final String id;
  final String hospitalName;
  final int utcOffsetMinutes;
  final ChargeableType type;
  final num amount;
  final num outstanding;
  final DateTime createdAt;

  factory Charge.fromJson(Map<String, dynamic> json) => Charge(
    id: json['id'] as String,
    hospitalName: json['hospitalName'] as String,
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num).toInt(),
    type: ChargeableType.fromWire(json['chargeableType'] as String),
    amount: json['amount'] as num,
    outstanding: json['outstanding'] as num,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}
