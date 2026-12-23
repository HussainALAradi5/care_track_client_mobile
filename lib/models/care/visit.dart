import '../../enums/care/appointment_status.dart';
import 'appointment.dart';
import 'clinical_session.dart';

/// What the visit screen shows: the appointment and, once started, its session. At least one is there: the server
/// opens the session to the patient's whole care team, but the appointment only to the clinicians who run it.
class Visit {
  const Visit({this.appointment, this.session}) : assert(appointment != null || session != null);

  final Appointment? appointment;

  /// Null while the visit has not started.
  final ClinicalSession? session;

  String get patientId => session?.patientId ?? appointment!.patientId;
  String get responsibleClinicianId => session?.responsibleClinicianId ?? appointment!.clinicianId;

  String get patientName {
    final name = session?.patientName ?? '';
    return name.isNotEmpty ? name : appointment?.patientName ?? '';
  }

  /// The session is the newer truth once there is one.
  AppointmentStatus get status => switch (session) {
    null => appointment!.status,
    final s => s.isFinished ? AppointmentStatus.completed : AppointmentStatus.inProgress,
  };

  Visit withSession(ClinicalSession value) => Visit(appointment: appointment, session: value);
}
