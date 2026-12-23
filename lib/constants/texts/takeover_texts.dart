/// Text of asking a colleague to take over an open visit.
class TakeoverTexts {
  const TakeoverTexts._();

  static String askedTitle(String name) => '$name asks you to take over this visit';
  static const askedHint = 'If you take over, you become responsible for the patient and get the room now.';
  static const accept = 'Take over';
  static const decline = "Can't take over";
  static const accepted = 'You are now responsible for this visit.';
  static const declined = "Answered: you can't take over.";

  static String waitingTitle(String name) => 'Waiting for $name to answer';
  static const waitingHint = 'The responsible doctor does not change until they accept.';
  static const withdraw = 'Withdraw request';
  static const withdrawn = 'Request withdrawn.';

  static const inRoom = 'In the room';
  static const free = 'At work and free: is asked first';
  static const ask = 'Ask to take over';
  static String asked(String name) => '$name was asked to take over.';
}
