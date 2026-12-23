/// POST .../appointments/{appointmentId}/session body.
class StartSessionRequest {
  const StartSessionRequest({required this.roomId, required this.expectedAppointmentVersion});

  final String roomId;
  final int expectedAppointmentVersion;

  Map<String, dynamic> toJson() => {'roomId': roomId, 'expectedAppointmentVersion': expectedAppointmentVersion};
}
