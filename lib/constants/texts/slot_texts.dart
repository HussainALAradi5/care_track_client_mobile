import '../../enums/care/slot_filter.dart';
import '../../enums/care/slot_state.dart';
import '../../l10n/texts.dart';

/// The words of the time picker.
class SlotTexts {
  const SlotTexts._();

  static String get weekBefore => texts.slotWeekBefore;
  static String get weekAfter => texts.slotWeekAfter;
  static String get next => texts.slotNext;
  static String free(int count) => texts.slotFree(count);
  static String get noneFree => texts.slotNoneFree;
  static String get selected => texts.slotSelected;
  static String get hasOwn => texts.slotHasOwn;
  static String get nothingFree => texts.slotNothingFree;
  static String get nothingMine => texts.slotNothingMine;
  static String get nothingAtAll => texts.slotNothingAtAll;

  static String filter(SlotFilter filter, int count) => switch (filter) {
    SlotFilter.free => texts.slotFilterFree(count),
    SlotFilter.all => texts.slotFilterAll(count),
    SlotFilter.mine => texts.slotFilterMine(count),
  };

  /// Said on a time that can't be chosen, besides its colour.
  static String? badge(SlotState state) => switch (state) {
    SlotState.free => null,
    SlotState.myVisit => texts.slotMyVisit,
    SlotState.myRequest => texts.slotMyRequest,
    SlotState.current => texts.slotCurrent,
    SlotState.unavailable => texts.slotUnavailable,
  };

  /// The parts of the day, each with the hour at which it ends.
  static List<(String, int)> get dayParts => [
    (texts.slotMorning, 12),
    (texts.slotAfternoon, 17),
    (texts.slotEvening, 24),
  ];
}
