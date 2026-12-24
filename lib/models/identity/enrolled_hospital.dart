/// GET /api/patients/me/hospitals item (EnrolledHospitalDto).
class EnrolledHospital {
  const EnrolledHospital({required this.id, required this.code, required this.name, required this.timeZone, this.city});

  final String id;
  final String code;
  final String name;
  final String? city;
  final String timeZone;

  /// The same hospital read again is no change, so what hangs on it is not loaded again.
  @override
  bool operator ==(Object other) =>
      other is EnrolledHospital &&
      other.id == id &&
      other.code == code &&
      other.name == name &&
      other.city == city &&
      other.timeZone == timeZone;

  @override
  int get hashCode => Object.hash(id, code, name, city, timeZone);

  factory EnrolledHospital.fromJson(Map<String, dynamic> json) => EnrolledHospital(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    city: json['city'] as String?,
    timeZone: json['timeZone'] as String,
  );
}
