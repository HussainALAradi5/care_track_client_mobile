import '../../enums/diagnostics/test_kind.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../enums/diagnostics/test_priority.dart';
import '../../enums/diagnostics/test_result_state.dart';

/// Text of tests and results: the visit, the doctor's results to review and the patient's own screens.
class TestTexts {
  const TestTexts._();

  static const title = 'Tests';
  static const one = 'Test';
  static const visitNotStarted = 'You can order tests once the visit has started.';
  static const nothingOrdered = 'No tests ordered yet';

  static const kinds = {TestKind.laboratory: 'Laboratory', TestKind.imaging: 'Imaging'};
  static const priorities = {TestPriority.routine: 'Routine', TestPriority.urgent: 'Urgent'};

  static const order = 'Order tests';
  static const pickTest = 'Test';
  static const addTest = 'Add a test';
  static const addAnother = 'Add another test';
  static String removeTest(int number) => 'Remove test $number';
  static const alreadyOnList = 'This test is already on the list.';
  static const question = 'What do you want to know?';
  static const questionHint = 'The laboratory or imaging reads this. For example: tired for a month, anaemia?';
  static const checkList = 'Check the list';
  static const confirmTitle = 'Check before you order';
  static const confirmHint = 'Tell the patient what to do before each test. They also see it under My results.';
  static const noPreparation = 'No preparation written for this test.';
  static const change = 'Change';
  static const ordered = 'Tests ordered.';
  static const alreadySaved = 'An earlier version of this was saved, this one was not. The latest is now shown.';
  static const visitNotReady = 'Tests can be ordered once the visit has started.';

  static String orderedBy(String name, String time) => 'Ordered by $name · $time';
  static String questionLine(String question) => 'Question: $question';
  static String preparationLine(String preparation) => 'Before the test: $preparation';
  static String closeReason(String? closedBy, String reason) =>
      closedBy == null ? 'Reason: $reason' : 'Reason ($closedBy): $reason';

  static const cancel = 'Cancel test';
  static String cancelTitle(String test) => 'Cancel $test?';
  static const cancelHint = 'It will not be done. This cannot be undone; you can order it again.';
  static const reason = 'Reason';
  static const cancelled = 'Test cancelled.';

  static const range = 'Range';
  static const noRange = 'No range';
  static String rangeBetween(String low, String high) => '$low to $high';
  static String rangeFrom(String low) => '$low or more';
  static String rangeUpTo(String high) => '$high or less';
  static const findings = 'Findings';
  static const conclusion = 'Conclusion';
  static String sentBy(String name, String time) => 'Sent by $name, $time';
  static String correctedBecause(String reason) => 'Corrected: $reason';
  static String reviewedBy(String name, String time) => 'Reviewed by $name, $time';
  static const noteForPatient = 'Note for the patient';
  static const doctorsNote = "Doctor's note";
  static const noteHint = 'What it means and what comes next. The patient reads it with the result.';
  static const urgentResult = 'Urgent result';
  static const showEarlier = 'Show earlier versions';
  static const hideEarlier = 'Hide earlier versions';
  static const earlierNote = 'Earlier version. A correction replaced it.';

  static const review = 'Review result';
  static const correctedMeanwhile = 'This result was corrected meanwhile. Read the new one before you review it.';
  static const noteOutdated = 'This result was corrected after you started the note. Read it again.';
  static const readAgain = 'I have read it';
  static const reviewDone = 'Mark as reviewed';
  static const reviewed = 'Reviewed. The patient can now read the result.';
  static const nothingToReviewHere = 'This result does not need a review any more.';

  static const navResults = 'Results';
  static const toReviewTitle = 'Results to review';
  static const toReviewSubtitle = 'Results of your patients that no doctor has reviewed yet, urgent first.';
  static const noResultsWaiting = 'No results waiting';
  static const noResultsWaitingHint = 'You are notified when a result arrives.';
  static String born(String date) => 'Born $date';
  static const bornUnknown = 'Date of birth not recorded';

  static const myTitle = 'My results';
  static const myOne = 'My test';
  static const mySubtitle = 'Tests your doctors ordered, and the results they reviewed.';
  static const noTests = 'No tests yet';
  static const noTestsHint = 'Tests your doctor orders appear here.';
  static const doctor = 'Doctor';
  static const hospital = 'Hospital';
  static const orderedOn = 'Ordered on';
  static const preparation = 'Before the test';
  static const result = 'Result';

  /// What the patient reads until they can read a result; null when they can.
  static String? patientNote(TestOrderStatus status, TestResultState result) => switch ((status, result)) {
    (TestOrderStatus.resulted, TestResultState.reviewed) => null,
    (TestOrderStatus.resulted, TestResultState.correcting) =>
      'This result is being corrected. Your doctor will look at it again.',
    (TestOrderStatus.resulted, _) => 'Waiting for your doctor. You can read the result once they have reviewed it.',
    (TestOrderStatus.ordered, _) => 'This test still has to be done. Bring your ID.',
    (TestOrderStatus.started, _) => 'This test is being done.',
    (TestOrderStatus.stopped, _) => 'This test could not be done. Ask your doctor what comes next.',
    (TestOrderStatus.cancelled, _) => 'Your doctor cancelled this test. You do not have to do it.',
  };
}
