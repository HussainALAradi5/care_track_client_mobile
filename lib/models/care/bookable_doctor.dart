/// Server BookableDoctorDto: a doctor of the hospital whom the patient may ask for.
class BookableDoctor {
  const BookableDoctor({required this.id, required this.name, this.departmentName, this.onCareTeam = false});

  final String id;
  final String name;
  final String? departmentName;

  /// The patient's own doctors come first.
  final bool onCareTeam;

  factory BookableDoctor.fromJson(Map<String, dynamic> json) => BookableDoctor(
    id: json['id'] as String,
    name: json['name'] as String,
    departmentName: json['departmentName'] as String?,
    onCareTeam: json['onCareTeam'] as bool,
  );
}
