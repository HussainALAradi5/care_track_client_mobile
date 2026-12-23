import 'dart:async';

import 'package:care_track_client_mobile/constants/motion.dart';
import 'package:care_track_client_mobile/controllers/ui/search_select_controller.dart';
import 'package:care_track_client_mobile/models/common/page_result.dart';
import 'package:care_track_client_mobile/models/ui/search_option.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a late answer to an older search never replaces a newer one', () async {
    final answers = <String, Completer<PageResult<SearchOption>>>{};
    final controller = SearchSelectController((term, _) => (answers[term] = Completer()).future);
    addTearDown(controller.dispose);
    void answer(String term) => answers[term]!.complete(
      PageResult(
        items: [SearchOption(id: term, label: term)],
        page: 0,
        pageSize: 20,
        totalItems: 1,
        totalPages: 1,
        hasNext: false,
      ),
    );
    Future<void> pause() => Future<void>.delayed(Motion.searchDebounce + const Duration(milliseconds: 50));

    controller.search('wou');
    await pause();
    controller.search('wound');
    await pause();
    answer('wound');
    await Future<void>.delayed(Duration.zero);
    answer('wou');
    await Future<void>.delayed(Duration.zero);
    expect(controller.items.single.id, 'wound');
    expect(controller.loading, isFalse);
  });
}
