import '../../config/endpoints.dart';
import '../../models/care/coming_reminder.dart';
import '../api/api_client.dart';

class VisitReminderService {
  VisitReminderService(this._api);

  final ApiClient _api;

  /// The person's own and their children's together, also while they look at one child's care.
  Future<List<ComingReminder>> coming() async => [
    for (final json in await _api.getList(Endpoints.visitReminders))
      ComingReminder.fromJson(json as Map<String, dynamic>),
  ];
}
