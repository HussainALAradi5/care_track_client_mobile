Map<String, dynamic> _words(String title, String text) => {
  'title': title,
  'sections': [
    {'title': 'Section', 'text': text},
  ],
};

Map<String, dynamic> privacyNoticeJson({String organizationId = 'o1', bool isPatient = true}) => {
  'organizationId': organizationId,
  'organizationName': 'Care Org',
  'hospitals': [
    if (isPatient) {'organizationId': organizationId, 'id': 'h1', 'name': 'Manama Hospital'},
  ],
  'contact': {
    'organizationId': organizationId,
    'legalName': 'Care Org W.L.L.',
    'address': 'Road 1, Manama',
    'email': 'privacy@care.test',
    'phoneNumber': null,
    'version': 0,
  },
  'notice': {'version': 1, 'english': _words('Your data', 'We treat you'), 'arabic': _words('بياناتك', 'نعالجك')},
};

Map<String, dynamic> privacyRequestJson({String status = 'WAITING', String? answer}) => {
  'id': 'r1',
  'organizationName': 'Care Org',
  'kind': 'CORRECTION',
  'details': 'My birth date is wrong',
  'status': status,
  'requestedAt': '2026-12-01T09:00:00Z',
  'dueAt': '2026-12-15T21:00:00Z',
  'outcome': answer == null ? null : 'DONE',
  'answer': answer,
  'answeredByName': answer == null ? null : 'Olga Officer',
  'version': 4,
  'canWithdraw': status == 'WAITING',
};
