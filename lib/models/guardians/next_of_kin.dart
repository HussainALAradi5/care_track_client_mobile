/// Server NextOfKinDto: whom to call about a patient; everything is null until somebody was named.
class NextOfKin {
  const NextOfKin({this.name, this.relationship, this.phoneNumber, this.version});

  final String? name;
  final String? relationship;
  final String? phoneNumber;
  final int? version;

  factory NextOfKin.fromJson(Map<String, dynamic> json) => NextOfKin(
    name: json['name'] as String?,
    relationship: json['relationship'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    version: (json['version'] as num?)?.toInt(),
  );
}
