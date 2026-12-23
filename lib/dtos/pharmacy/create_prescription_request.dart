import 'prescription_item_request.dart';

/// POST .../sessions/{sessionId}/prescriptions body.
class CreatePrescriptionRequest {
  const CreatePrescriptionRequest({required this.expectedSessionVersion, required this.items});

  final int expectedSessionVersion;
  final List<PrescriptionItemRequest> items;

  Map<String, dynamic> toJson() => {
    'expectedSessionVersion': expectedSessionVersion,
    'items': [for (final item in items) item.toJson()],
  };
}
