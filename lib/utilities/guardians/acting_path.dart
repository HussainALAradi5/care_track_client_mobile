import '../../config/endpoints.dart';

/// Calls about the signed-in person's own account, also while they act for a child.
const _accountPaths = [
  '/auth/',
  '/guardians/',
  '/public/',
  Endpoints.notifications,
  Endpoints.privacyNotices,
  Endpoints.visitReminders,
];

/// Whether a call says which child it is for. Every call does unless it is known to be about the account: a forgotten
/// one is then refused, instead of showing the adult's own record as the child's.
bool isForPatient(String path, String method) {
  if (path == Endpoints.chatConversations) return method == 'POST';
  if (path.startsWith('/chat/')) return path.startsWith(Endpoints.chatHospitals);
  return !_accountPaths.any(path.startsWith);
}
