import '../../enums/pharmacy/prescription_status.dart';
import 'prescription_item.dart';

/// Server PrescriptionDto: the medicines a doctor prescribed after one visit.
class Prescription {
  const Prescription({
    required this.id,
    required this.hospitalName,
    required this.prescriberId,
    required this.prescriberName,
    required this.status,
    required this.issuedAt,
    required this.items,
    this.cancelReason,
  });

  final String id;
  final String hospitalName;
  final String prescriberId;
  final String prescriberName;
  final PrescriptionStatus status;
  final DateTime issuedAt;
  final List<PrescriptionItem> items;

  /// For staff only: the server leaves it empty for the patient.
  final String? cancelReason;

  /// Something semi-controlled can still be collected, which needs the paper the doctor signed.
  bool get needsPaper =>
      (status == PrescriptionStatus.issued || status == PrescriptionStatus.partiallyCollected) &&
      items.any((item) => item.isSemiControlled && item.remainingQuantity > 0);

  factory Prescription.fromJson(Map<String, dynamic> json) => Prescription(
    id: json['id'] as String,
    hospitalName: json['hospitalName'] as String,
    prescriberId: json['prescriberId'] as String,
    prescriberName: json['prescriberName'] as String,
    status: PrescriptionStatus.fromWire(json['status'] as String),
    issuedAt: DateTime.parse(json['issuedAt'] as String).toLocal(),
    items: [for (final item in json['items'] as List<dynamic>) PrescriptionItem.fromJson(item as Map<String, dynamic>)],
    cancelReason: json['cancelReason'] as String?,
  );
}
