/// GET /api/patients/me/hospitals item (EnrolledHospitalDto).
class EnrolledHospital {
  const EnrolledHospital({
    required this.id,
    required this.code,
    required this.name,
    required this.timeZone,
    this.city,
    this.consultationPrice,
  });

  final String id;
  final String code;
  final String name;
  final String? city;
  final String timeZone;

  /// In BHD: 0 is free, null when a private hospital has no price yet.
  final double? consultationPrice;

  /// The same hospital read again is no change, so what hangs on it is not loaded again.
  @override
  bool operator ==(Object other) =>
      other is EnrolledHospital &&
      other.id == id &&
      other.code == code &&
      other.name == name &&
      other.city == city &&
      other.timeZone == timeZone &&
      other.consultationPrice == consultationPrice;

  @override
  int get hashCode => Object.hash(id, code, name, city, timeZone, consultationPrice);

  factory EnrolledHospital.fromJson(Map<String, dynamic> json) => EnrolledHospital(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    city: json['city'] as String?,
    timeZone: json['timeZone'] as String,
    consultationPrice: (json['consultationPrice'] as num?)?.toDouble(),
  );
}
