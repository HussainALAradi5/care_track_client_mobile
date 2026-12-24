import '../../enums/privacy/privacy_request_kind.dart';

/// Text of the My data screen and the privacy notice.
class PrivacyTexts {
  const PrivacyTexts._();

  static const title = 'My data';
  static String titleOf(String name) => 'Data of $name';
  static const profileTitle = 'Privacy';
  static const profileBody = 'See how your data is used, save a copy, or ask for a correction.';

  static const noticeTitle = 'Privacy notice';
  static const answersFor = 'Who answers for your data';
  static const read = 'I have read this';
  static const english = 'English';
  static const arabic = 'العربية';

  static const copyTitle = 'A copy of your data';
  static const copyBody =
      'Everything a hospital holds about you in CareTrack, with your files, in one ZIP. You may have to sign in again first, so '
      'nobody else can take it from your phone. The file is not locked: keep it somewhere only you can open.';
  static const notPatient = 'You are not a patient at a hospital here, so there is no medical record to copy.';
  static const save = 'Save';
  static const saved = 'Your copy is saved.';
  static const otherAccount = 'That was another account. Sign in again with your own.';

  static const askTitle = 'Ask about your data';
  static const organization = 'Who to ask';
  static const kind = 'What do you need?';
  static const details = 'Details';
  static const detailsHint = 'For example what is wrong and what it should be.';
  static const stopUseHint =
      'Medical records must be kept for at least 10 years, so they cannot be deleted. Other uses can be stopped.';
  static const send = 'Send request';
  static const sent = 'Your request was sent. You get the answer here.';

  static const mineTitle = 'Your requests';
  static const empty = 'No requests yet';
  static const emptyHint = 'What you ask above shows here with its answer.';
  static String asked(String organization, String when) => '$organization · Asked $when';
  static String due(String when) => 'Answer by $when';
  static String answeredBy(String name) => 'By $name';
  static const complain =
      'Not satisfied? You can complain to the Personal Data Protection Authority at www.pdp.gov.bh.';
  static const withdraw = 'Withdraw';
  static const withdrawTitle = 'Withdraw this request?';
  static const withdrawBody = 'Nobody will answer it. You can send a new one later.';
  static const withdrawn = 'Request withdrawn.';

  static const answerOnWebsite = 'Open the CareTrack website to answer privacy requests.';

  static const kinds = {
    PrivacyRequestKind.correction: 'Correct my details',
    PrivacyRequestKind.stopUse: 'Stop a use of my data',
    PrivacyRequestKind.problem: 'Report a privacy problem',
  };
}
