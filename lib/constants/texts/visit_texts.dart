import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/care/treatment_category.dart';

/// Text of the clinician's visit screen.
class VisitTexts {
  const VisitTexts._();

  static String get title => texts.visitTitle;
  static String get section => texts.visitSection;
  static String get patientNotArrived => texts.visitPatientNotArrived;
  static String get noRoom => texts.visitNoRoom;
  static String checkIn(String room) => texts.visitCheckIn(isolate(room));
  static String checkedIn(String room) => texts.visitCheckedIn(isolate(room));
  static String inRoom(String room, String until) => texts.visitInRoom(isolate(room), isolate(until));
  static String get checkOut => texts.visitCheckOut;
  static String checkedOut(String room) => texts.visitCheckedOut(isolate(room));

  static String get start => texts.visitStart;
  static String get notStarted => texts.visitNotStarted;
  static String get started => texts.visitStarted;
  static String get doctor => texts.visitDoctor;
  static String get startedAt => texts.visitStartedAt;
  static String get endedAt => texts.visitEndedAt;
  static String get summary => texts.visitSummary;

  static String get treatments => texts.visitTreatments;
  static String get noTreatments => texts.visitNoTreatments;
  static String get addTreatment => texts.visitAddTreatment;
  static String get treatmentAdded => texts.visitTreatmentAdded;
  static String get treatmentAlreadySaved => texts.visitTreatmentAlreadySaved;
  static String get treatmentType => texts.visitTreatmentType;
  static String get chooseTreatment => texts.visitChooseTreatment;
  static String get whatWasDone => texts.visitWhatWasDone;
  static String get outcome => texts.visitOutcome;
  static String outcomeLine(String outcome) => texts.visitOutcomeLine(isolate(outcome));
  static String typeDetail(TreatmentCategory category, int minutes) =>
      texts.visitTypeDetail(categories[category]!, minutes);

  static String get handOver => texts.visitHandOver;
  static String get handOverTitle => texts.visitHandOverTitle;
  static String get handOverHint => texts.visitHandOverHint;
  static String get noCandidates => texts.visitNoCandidates;
  static String get checkAgain => texts.visitCheckAgain;
  static String get reason => texts.visitReason;
  static String handedOver(String name) => texts.visitHandedOver(isolate(name));

  static String get finish => texts.visitFinish;
  static String get finishTitle => texts.visitFinishTitle;
  static String get finishHint => texts.visitFinishHint;
  static String get finished => texts.visitFinished;

  static Map<TreatmentCategory, String> get categories => {
    TreatmentCategory.consultation: texts.visitCategoriesConsultation,
    TreatmentCategory.procedure: texts.visitCategoriesProcedure,
    TreatmentCategory.imaging: texts.visitCategoriesImaging,
    TreatmentCategory.laboratory: texts.visitCategoriesLaboratory,
    TreatmentCategory.emergency: texts.visitCategoriesEmergency,
    TreatmentCategory.therapy: texts.visitCategoriesTherapy,
  };
}
