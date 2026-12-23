import 'package:care_track_client_mobile/models/common/paged_items.dart';
import 'package:care_track_client_mobile/widgets/common/feedback/paged_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<double> spaceUnderLastRow(WidgetTester tester, {required bool insideCard}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: PagedList<String>(
              value: const AsyncData(PagedItems(items: ['one', 'two'], nextPage: 1, hasNext: false)),
              idOf: (item) => item,
              insideCard: insideCard,
              emptyIcon: Icons.list,
              emptyTitle: 'Nothing',
              onRetry: () {},
              onLoadMore: () async {},
              itemBuilder: (item) => SizedBox(height: 40, child: Text(item)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final row = find.ancestor(of: find.text('two'), matching: find.byType(SizedBox)).first;
    return tester.getBottomLeft(find.byType(PagedList<String>)).dy - tester.getBottomLeft(row).dy;
  }

  testWidgets('a list inside a card ends at its last row, a page list leaves room', (tester) async {
    expect(await spaceUnderLastRow(tester, insideCard: true), 0);
    expect(await spaceUnderLastRow(tester, insideCard: false), greaterThan(0));
  });
}
