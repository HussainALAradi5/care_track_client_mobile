import 'package:flutter_test/flutter_test.dart';

/// Lets a sheet open over a button that spins until it closes, so nothing settles.
Future<void> letSheetOpen(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

/// MyChildDto as the server sends it.
Map<String, dynamic> myChildJson({
  String childId = 'sara',
  String name = 'Sara Child',
  String hospitalId = 'h1',
  String status = 'CONFIRMED',
}) => {
  'id': '$childId-$hospitalId',
  'hospitalId': hospitalId,
  'hospitalName': 'Hospital $hospitalId',
  'hospitalTimeZone': 'Asia/Bahrain',
  'organizationId': 'o-$hospitalId',
  'childId': status == 'CONFIRMED' ? childId : null,
  'childName': name,
  'birthDate': '${DateTime.now().year - 8}-01-01',
  'relationship': 'MOTHER',
  'status': status,
  'endsOn': '${DateTime.now().year + 10}-01-01',
};

const noKinJson = {'name': null, 'relationship': null, 'phoneNumber': null, 'version': null};

/// PatientContactsDto of an adult without a next of kin.
const adultContactsJson = {
  'birthDate': '1990-02-03',
  'isChild': false,
  'guardians': <Object>[],
  'nextOfKin': noKinJson,
};
