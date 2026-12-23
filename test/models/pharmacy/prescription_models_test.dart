import 'package:care_track_client_mobile/constants/texts/prescription_texts.dart';
import 'package:care_track_client_mobile/enums/pharmacy/medicine_form.dart';
import 'package:care_track_client_mobile/enums/pharmacy/prescription_status.dart';
import 'package:care_track_client_mobile/models/pharmacy/medicine.dart';
import 'package:care_track_client_mobile/models/pharmacy/prescription.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/prescription_json.dart';

void main() {
  test('PrescriptionDto with its medicines and decimal amounts', () {
    final p = Prescription.fromJson(
      prescriptionJson(status: 'PARTIALLY_COLLECTED', items: [prescriptionItemJson(quantity: 2.5, collected: 1.125)]),
    );
    expect((p.id, p.hospitalName, p.prescriberId, p.prescriberName), ('rx1', 'Dev Hospital', 'u2', 'Dana Doctor'));
    expect((p.status, p.cancelReason), (PrescriptionStatus.partiallyCollected, null));
    expect(p.issuedAt.toUtc(), DateTime.utc(2026, 11, 5, 9, 30));
    final item = p.items.single;
    expect((item.medicineName, item.strength, item.form), ('Paracetamol', '500 mg', MedicineForm.tablet));
    expect((item.dose, item.route, item.frequency, item.durationDays), ('1 tablet', 'By mouth', 'Twice a day', 5));
    expect((item.quantity, item.collectedQuantity, item.remainingQuantity), (2.5, 1.125, 1.375));
  });

  test('every status and form of the server is known', () {
    for (final status in ['ISSUED', 'PARTIALLY_COLLECTED', 'COLLECTED', 'CANCELLED']) {
      expect(PrescriptionStatus.fromWire(status).wire, status);
    }
    for (final form in ['TABLET', 'CAPSULE', 'LIQUID', 'INJECTION', 'CREAM', 'INHALER', 'PATCH', 'OTHER']) {
      expect(MedicineForm.fromWire(form).wire, form);
    }
  });

  test('a strength already in the name is not repeated', () {
    expect(PrescriptionTexts.named('Amoxicillin', '500 mg'), 'Amoxicillin 500 mg');
    expect(PrescriptionTexts.named('Amoxicillin 500 MG', '500 mg'), 'Amoxicillin 500 MG');
    expect(PrescriptionTexts.named('Dolex 1500 mg', '500 mg'), 'Dolex 1500 mg 500 mg');
  });

  test('MedicineDto', () {
    final m = Medicine.fromJson(medicineJson());
    expect((m.id, m.name, m.strength, m.form), ('med1', 'Paracetamol', '500 mg', MedicineForm.tablet));
    expect(m.genericName, 'Generic Paracetamol');
  });
}
