import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/family_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('a visit of a child says whom to call, and can be hidden from the guardians', (tester) async {
    final visit = VisitServer(session: sessionJson())
      ..contacts = {
        'birthDate': '${DateTime.now().year - 8}-01-01',
        'isChild': true,
        'guardians': [
          {'userId': 'g1', 'name': 'Mona', 'relationship': 'MOTHER', 'phoneNumber': '+97333111222'},
        ],
        'nextOfKin': noKinJson,
      };
    final server = await pumpVisit(tester, visit);
    expect(find.text('Child, 8 years'), findsOneWidget);
    expect(find.text('Mona, +97333111222'), findsOneWidget);
    expect(find.text('No next of kin was named.'), findsOneWidget);

    await tester.tap(find.text('Hide from guardians'));
    await letSheetOpen(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Reason, for the care team only'), 'Afraid at home');
    await tester.pump();
    await tapLast(tester, 'Hide from guardians');
    final sent = server.requests.lastWhere((r) => r.path == hidingPath && r.method == 'POST');
    expect(sent.data, {'reason': 'Afraid at home'});
    expect(find.text('Hidden from the guardians: Afraid at home'), findsOneWidget);

    await tester.tap(find.text('Show to guardians'));
    await letSheetOpen(tester);
    await tapLast(tester, 'Show to guardians');
    expect(visit.hiddenBecause, isNull);
    expect(find.text('Hide from guardians'), findsOneWidget);
  });

  testWidgets('an adult has only a next of kin, and nothing to hide', (tester) async {
    final server = await pumpVisit(tester, VisitServer(session: sessionJson()));
    expect(find.text('No next of kin was named.'), findsOneWidget);
    expect(find.textContaining('Child,'), findsNothing);
    expect(server.requests.where((r) => r.path == hidingPath), isEmpty);
  });
}
