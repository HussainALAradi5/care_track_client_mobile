import '../../enums/care/treatment_category.dart';

/// Text of the clinician's visit screen.
class VisitTexts {
  const VisitTexts._();

  static const title = 'Visit';
  static const section = 'Visit';
  static const patientNotArrived = 'The patient has not been checked in.';
  static const noRoom = 'You have no room planned today. Ask the scheduler to plan one.';
  static String checkIn(String room) => 'Check in to $room';
  static String checkedIn(String room) => 'You are checked in to $room.';
  static String inRoom(String room, String until) => 'You are in $room, planned until $until.';
  static const checkOut = 'Check out';
  static String checkedOut(String room) => 'You checked out of $room.';

  static const start = 'Start visit';
  static const notStarted = 'This visit has not started yet.';
  static const started = 'Visit started.';
  static const doctor = 'Doctor';
  static const startedAt = 'Started';
  static const endedAt = 'Ended';
  static const summary = 'Summary';

  static const treatments = 'Treatments';
  static const noTreatments = 'No treatments recorded yet';
  static const addTreatment = 'Add treatment';
  static const treatmentAdded = 'Treatment added.';
  static const treatmentAlreadySaved = 'This treatment was already saved. Check the list.';
  static const treatmentType = 'Treatment';
  static const chooseTreatment = 'Choose a treatment';
  static const whatWasDone = 'What was done';
  static const outcome = 'Outcome';
  static String outcomeLine(String outcome) => 'Outcome: $outcome';
  static String typeDetail(TreatmentCategory category, int minutes) => '${categories[category]} · $minutes min';

  static const handOver = 'Hand over';
  static const handOverTitle = 'Hand over this visit';
  static const handOverHint =
      'A doctor in the room gets the visit at once. A doctor who is free elsewhere is asked first, and you stay '
      'responsible until they accept.';
  static const noCandidates =
      "No other doctor of this patient's care team is in the room, or at work and free. An administrator can add a "
      'doctor to the care team.';
  static const checkAgain = 'Check again';
  static const reason = 'Reason';
  static String handedOver(String name) => 'Visit handed over to $name.';

  static const finish = 'Finish visit';
  static const finishTitle = 'Finish this visit';
  static const finishHint =
      'The patient can read this summary once the visit is finished. It cannot be changed afterwards.';
  static const finished = 'Visit finished. The patient can now read the summary.';

  static const categories = {
    TreatmentCategory.consultation: 'Consultation',
    TreatmentCategory.procedure: 'Procedure',
    TreatmentCategory.imaging: 'Imaging',
    TreatmentCategory.laboratory: 'Laboratory',
    TreatmentCategory.emergency: 'Emergency',
    TreatmentCategory.therapy: 'Therapy',
  };
}
