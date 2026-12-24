/// Text of My family, of acting for a child, and of the check before somebody uses the app for their own care.
class FamilyTexts {
  const FamilyTexts._();

  static const title = 'My family';
  static const subtitle = 'Look after the care of your children, and say whom the hospital can call.';
  static String forPerson(String name) => 'For: $name';
  static const me = 'Me';
  static const whoTitle = 'Who are these pages for?';
  static String actingFor(String name, String age) => 'You are looking after $name, $age';
  static const backToMe = 'Back to me';
  static String careOf(String name) => 'Care of $name';
  static const childrenTitle = 'Children';
  static const add = 'Add a child';
  static const addHospital = 'Add a hospital';
  static const open = 'Open';
  static const openNow = 'Open now';
  static const stop = 'Stop looking after';
  static const withdraw = 'Withdraw';
  static const stopTitle = 'Stop looking after this child?';
  static String stopMessage(String name, String hospital) =>
      'You will no longer see the care of $name at $hospital. To come back, the hospital has to check your papers again.';
  static const withdrawTitle = 'Withdraw this request?';
  static String withdrawMessage(String name) => 'The hospital will no longer check your request for $name.';
  static const stopped = 'Done. You can add the child again any time.';
  static const emptyTitle = 'No children yet';
  static const emptyHint = 'Add a child to book and follow their care.';
  static String waiting(String hospital) =>
      'Bring your ID and the birth certificate or court paper to the reception of $hospital.';
  static String askHospital(String hospital) => 'Ask $hospital if you have questions.';
  static String until(String day) => 'You can look after this child until $day.';
  static const accessEnded = 'You can no longer act for this child. These are your own pages.';
  static const noHospitalHint = 'Add a hospital for this child in My family.';

  static const addLead =
      'The hospital checks your ID and the birth certificate or court paper before you see anything.';
  static String hospitalTitle(String name) => 'Add a hospital for $name';
  static const childName = "Child's full name";
  static const childNameHint = 'As on the birth certificate';
  static const birthDate = 'Birth date';
  static const gender = 'Gender';
  static const relationship = 'You are the';
  static const hospital = 'Hospital';
  static const hospitalPlaceholder = 'Type to find a hospital';
  static const send = 'Send request';
  static String sent(String hospital) => 'Sent. Bring your papers to the reception of $hospital.';

  static const kinTitle = 'Next of kin';
  static const kinLeadMe = 'Whom should the hospital call about you?';
  static String kinLeadChild(String name) => 'Whom should the hospital call about $name?';
  static const kinName = 'Name';
  static const kinRelationship = 'Relationship';
  static const kinRelationshipHint = 'For example brother or friend';
  static const kinPhone = 'Mobile number';
  static const kinPhoneHint = 'With the country code, for example +97333123456';
  static const kinPhoneInvalid = 'Start with + and the country code, digits only.';
  static const save = 'Save';
  static const saved = 'Saved.';

  static const birthTitle = 'When were you born?';
  static const birthLead =
      'We need your birth date before you use CareTrack for your own care. It can be entered once; afterwards only your '
      'hospital can correct it.';
  static const birthChoose = 'Choose your birth date';
  static const birthSave = 'Save and continue';
  static const birthConfirmTitle = 'Is this your birth date?';
  static String birthConfirmMessage(String day) => 'You entered $day. You cannot change it yourself afterwards.';
  static const birthConfirm = 'Yes, save it';
  static const birthChange = 'No, change it';
  static const underAgeTitle = 'A parent or guardian looks after your care here';
  static String underAgeLead(int age) =>
      'CareTrack is for people from $age years. Your parent or guardian can add you in their own account and bring '
      "their papers to the hospital's reception.\n\nIs your birth date wrong? Ask the reception of your hospital to "
      'correct it.';
  static const underAgeSignUp =
      'You are too young for your own account, and nothing was saved. Your parent or guardian can add you in their own '
      "account and bring their papers to the hospital's reception.";
}
