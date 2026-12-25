import 'package:flutter_riverpod/misc.dart';

import '../../enums/notifications/notification_link_type.dart';
import 'appointments_controller.dart';
import 'bookings_controller.dart';
import 'home_summary_controller.dart';
import 'my_appointment_controller.dart';

/// News about the patient's visits and requests.
const visitNews = {NotificationLinkType.appointment, NotificationLinkType.booking};

/// What shows the patient's visits; read again on such news, so no list keeps the old time next to the message.
final List<ProviderOrFamily> visitNewsProviders = [
  appointmentsProvider,
  bookingsProvider,
  homeSummaryProvider,
  myAppointmentProvider,
];
