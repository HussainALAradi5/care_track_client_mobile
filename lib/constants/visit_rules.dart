/// The server's limits on what is written during a visit.
class VisitRules {
  const VisitRules._();

  static const summaryMax = 4000;
  static const treatmentDescriptionMax = 4000;
  static const treatmentOutcomeMax = 2000;
  static const handoverReasonMax = 500;
  static const historyConditionMax = 200;
  static const historyDescriptionMax = 5000;

  /// How far back an onset date can be picked.
  static const onsetYearsBack = 120;

  /// The server refuses a report time in the future, so a phone whose clock runs a little ahead still passes.
  static const clockAllowance = Duration(minutes: 1);
}
