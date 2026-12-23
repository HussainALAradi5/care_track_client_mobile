/// PrescriptionItemDto as the server sends it.
Map<String, dynamic> prescriptionItemJson({
  String id = 'i1',
  String name = 'Paracetamol',
  num quantity = 10,
  num collected = 0,
}) => {
  'id': id,
  'code': 'RXI-1',
  'medicineId': 'med1',
  'medicineName': name,
  'strength': '500 mg',
  'form': 'TABLET',
  'dose': '1 tablet',
  'route': 'By mouth',
  'frequency': 'Twice a day',
  'durationDays': 5,
  'quantity': quantity,
  'collectedQuantity': collected,
  'remainingQuantity': quantity - collected,
  'isCollected': collected >= quantity,
};

/// PrescriptionDto as the server sends it.
Map<String, dynamic> prescriptionJson({
  String id = 'rx1',
  String status = 'ISSUED',
  String prescriberId = 'u2',
  String? cancelReason,
  List<Map<String, dynamic>>? items,
}) => {
  'id': id,
  'code': 'RX-1',
  'hospitalId': 'h1',
  'hospitalName': 'Dev Hospital',
  'sessionId': 's1',
  'patientId': 'p1',
  'patientName': 'Rana Patient',
  'patientDateOfBirth': '1990-02-03',
  'prescriberId': prescriberId,
  'prescriberName': 'Dana Doctor',
  'status': status,
  'issuedAt': '2026-11-05T09:30:00Z',
  'cancelledAt': status == 'CANCELLED' ? '2026-11-05T10:00:00Z' : null,
  'cancelReason': cancelReason,
  'items': items ?? [prescriptionItemJson()],
};

/// MedicineDto as the server sends it.
Map<String, dynamic> medicineJson({String id = 'med1', String name = 'Paracetamol', String strength = '500 mg'}) => {
  'id': id,
  'code': 'MED-1',
  'name': name,
  'hospitalId': 'h1',
  'genericName': 'Generic $name',
  'brandName': null,
  'strength': strength,
  'form': 'TABLET',
  'description': 'For pain',
  'manufacturerCompanyId': 'c1',
  'manufacturerName': 'Pharma',
  'originCountryId': 'co1',
  'originCountryCode': 'IQ',
  'originCityId': 'ci1',
  'originAddressLine': 'Street 1',
  'authorizedCountryId': 'co1',
  'authorizationReference': 'A-1',
  'status': 'ACTIVE',
};
