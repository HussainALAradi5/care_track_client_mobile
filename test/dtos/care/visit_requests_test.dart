import 'package:care_track_client_mobile/dtos/care/create_family_history_request.dart';
import 'package:care_track_client_mobile/dtos/care/create_medical_history_request.dart';
import 'package:care_track_client_mobile/enums/care/family_relative_type.dart';
import 'package:care_track_client_mobile/enums/care/medical_history_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CreateMedicalHistoryRequest sends a calendar day and drops empty details', () {
    final request = CreateMedicalHistoryRequest(
      condition: ' Asthma ',
      description: '  ',
      onsetDate: DateTime(2001, 3, 4),
      status: MedicalHistoryStatus.resolved,
    );
    expect(request.toJson(), {
      'condition': 'Asthma',
      'description': null,
      'onsetDate': '2001-03-04',
      'status': 'RESOLVED',
    });
  });

  test('CreateFamilyHistoryRequest sends its instant in UTC', () {
    final request = CreateFamilyHistoryRequest(
      relativeType: FamilyRelativeType.grandparent,
      condition: 'Diabetes',
      description: 'Type 2',
      reportedAt: DateTime.utc(2026, 11, 5, 9).toLocal(),
    );
    expect(request.toJson(), {
      'relativeType': 'GRANDPARENT',
      'condition': 'Diabetes',
      'description': 'Type 2',
      'reportedAt': '2026-11-05T09:00:00.000Z',
    });
  });
}
