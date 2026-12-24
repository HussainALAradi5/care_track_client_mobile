import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/diagnostics/test_kind.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../enums/diagnostics/test_priority.dart';
import '../../enums/diagnostics/test_result_state.dart';

/// Text of tests and results: the visit, the doctor's results to review and the patient's own screens.
class TestTexts {
  const TestTexts._();

  static String get title => texts.testTitle;
  static String get one => texts.testOne;
  static String get visitNotStarted => texts.testVisitNotStarted;
  static String get nothingOrdered => texts.testNothingOrdered;

  static Map<TestKind, String> get kinds => {
    TestKind.laboratory: texts.testKindsLaboratory,
    TestKind.imaging: texts.testKindsImaging,
  };
  static Map<TestPriority, String> get priorities => {
    TestPriority.routine: texts.testPrioritiesRoutine,
    TestPriority.urgent: texts.testPrioritiesUrgent,
  };

  static String get order => texts.testOrder;
  static String get pickTest => texts.testPickTest;
  static String get addTest => texts.testAddTest;
  static String get addAnother => texts.testAddAnother;
  static String removeTest(int number) => texts.testRemoveTest(number);
  static String get alreadyOnList => texts.testAlreadyOnList;
  static String get question => texts.testQuestion;
  static String get questionHint => texts.testQuestionHint;
  static String get checkList => texts.testCheckList;
  static String get confirmTitle => texts.testConfirmTitle;
  static String get confirmHint => texts.testConfirmHint;
  static String get noPreparation => texts.testNoPreparation;
  static String get change => texts.testChange;
  static String get ordered => texts.testOrdered;
  static String get alreadySaved => texts.testAlreadySaved;
  static String get visitNotReady => texts.testVisitNotReady;

  static String orderedBy(String name, String time) => texts.testOrderedBy(isolate(name), isolate(time));
  static String questionLine(String question) => texts.testQuestionLine(isolate(question));
  static String preparationLine(String preparation) => texts.testPreparationLine(isolate(preparation));
  static String closeReason(String? closedBy, String reason) =>
      closedBy == null ? texts.testClosedBy(isolate(reason)) : texts.testClosedBy2(closedBy, isolate(reason));

  static String get cancel => texts.testCancel;
  static String cancelTitle(String test) => texts.testCancelTitle(isolate(test));
  static String get cancelHint => texts.testCancelHint;
  static String get reason => texts.testReason;
  static String get cancelled => texts.testCancelled;

  static String get range => texts.testRange;
  static String get noRange => texts.testNoRange;
  static String rangeBetween(String low, String high) => texts.testRangeBetween(isolate(low), isolate(high));
  static String rangeFrom(String low) => texts.testRangeFrom(isolate(low));
  static String rangeUpTo(String high) => texts.testRangeUpTo(isolate(high));
  static String get findings => texts.testFindings;
  static String get conclusion => texts.testConclusion;
  static String sentBy(String name, String time) => texts.testSentBy(isolate(name), isolate(time));
  static String correctedBecause(String reason) => texts.testCorrectedBecause(isolate(reason));
  static String reviewedBy(String name, String time) => texts.testReviewedBy(isolate(name), isolate(time));
  static String get noteForPatient => texts.testNoteForPatient;
  static String get doctorsNote => texts.testDoctorsNote;
  static String get noteHint => texts.testNoteHint;
  static String get urgentResult => texts.testUrgentResult;
  static String get showEarlier => texts.testShowEarlier;
  static String get hideEarlier => texts.testHideEarlier;
  static String get earlierNote => texts.testEarlierNote;

  static String get review => texts.testReview;
  static String get correctedMeanwhile => texts.testCorrectedMeanwhile;
  static String get noteOutdated => texts.testNoteOutdated;
  static String get readAgain => texts.testReadAgain;
  static String get reviewDone => texts.testReviewDone;
  static String get reviewed => texts.testReviewed;
  static String get nothingToReviewHere => texts.testNothingToReviewHere;

  static String get navResults => texts.testNavResults;
  static String get toReviewTitle => texts.testToReviewTitle;
  static String get toReviewSubtitle => texts.testToReviewSubtitle;
  static String get noResultsWaiting => texts.testNoResultsWaiting;
  static String get noResultsWaitingHint => texts.testNoResultsWaitingHint;
  static String born(String date) => texts.testBorn(isolate(date));
  static String get bornUnknown => texts.testBornUnknown;

  static String get myTitle => texts.testMyTitle;
  static String get myOne => texts.testMyOne;
  static String get mySubtitle => texts.testMySubtitle;
  static String get noTests => texts.testNoTests;
  static String get noTestsHint => texts.testNoTestsHint;
  static String get doctor => texts.testDoctor;
  static String get hospital => texts.testHospital;
  static String get orderedOn => texts.testOrderedOn;
  static String get preparation => texts.testPreparation;
  static String get result => texts.testResult;

  /// What the patient reads until they can read a result; null when they can.
  static String? patientNote(TestOrderStatus status, TestResultState result) => switch ((status, result)) {
    (TestOrderStatus.resulted, TestResultState.reviewed) => null,
    (TestOrderStatus.resulted, TestResultState.correcting) => texts.testPatientNoteResultedCorrecting,
    (TestOrderStatus.resulted, _) => texts.testPatientNoteResulted,
    (TestOrderStatus.ordered, _) => texts.testPatientNoteOrdered,
    (TestOrderStatus.started, _) => texts.testPatientNoteStarted,
    (TestOrderStatus.stopped, _) => texts.testPatientNoteStopped,
    (TestOrderStatus.cancelled, _) => texts.testPatientNoteCancelled,
  };
}
