import 'package:care_track_client_mobile/enums/care/allergy_kind.dart';
import 'package:care_track_client_mobile/enums/care/allergy_severity.dart';
import 'package:care_track_client_mobile/enums/care/allergy_state.dart';
import 'package:care_track_client_mobile/enums/care/medicine_allergy_result.dart';
import 'package:care_track_client_mobile/models/care/allergy_overview.dart';
import 'package:care_track_client_mobile/models/care/medicine_allergy.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/allergy_json.dart';

void main() {
  test('AllergyOverviewDto with an active and a closed allergy', () {
    final overview = AllergyOverview.fromJson(
      allergyOverviewJson([allergyJson(), allergyJson(id: 'al2', closeReason: 'Wrong')]),
    );
    expect((overview.state, overview.confirmedByName, overview.confirmedAt), (AllergyState.recorded, null, null));
    final active = overview.active.single;
    expect((active.id, active.kind, active.name), ('al1', AllergyKind.group, 'Penicillins'));
    expect((active.reaction, active.severity, active.closedAt), ('Rash', AllergySeverity.severe, null));
    final closed = overview.allergies.last;
    expect((closed.isActive, closed.closedByName, closed.closeReason), (false, 'Omar Next', 'Wrong'));
  });

  test('every wire value of the server is known', () {
    for (final state in ['NOT_ASKED', 'NONE_KNOWN', 'RECORDED']) {
      expect(AllergyState.fromWire(state).wire, state);
    }
    for (final kind in ['INGREDIENT', 'GROUP', 'WRITTEN']) {
      expect(AllergyKind.fromWire(kind).wire, kind);
    }
    for (final severity in ['MILD', 'MODERATE', 'SEVERE', 'UNKNOWN']) {
      expect(AllergySeverity.fromWire(severity).wire, severity);
    }
  });

  test('only a match and a related match need a reason', () {
    for (final (result, needed) in [('MATCH', true), ('RELATED', true), ('NOT_CHECKED', false), ('NO_MATCH', false)]) {
      final found = MedicineAllergy.fromJson(medicineAllergyJson(result: result));
      expect((found.result.wire, found.isMatch), (result, needed));
    }
    expect(() => MedicineAllergyResult.fromWire('NEW'), throwsStateError, reason: 'never taken for no match');
  });
}
