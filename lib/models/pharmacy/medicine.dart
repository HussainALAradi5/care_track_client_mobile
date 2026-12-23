import '../../enums/pharmacy/medicine_form.dart';

/// Server MedicineDto: a medicine on the hospital's list, with what the picker shows of it.
class Medicine {
  const Medicine({
    required this.id,
    required this.name,
    required this.genericName,
    required this.strength,
    required this.form,
  });

  final String id;
  final String name;
  final String genericName;
  final String strength;
  final MedicineForm form;

  factory Medicine.fromJson(Map<String, dynamic> json) => Medicine(
    id: json['id'] as String,
    name: json['name'] as String,
    genericName: json['genericName'] as String,
    strength: json['strength'] as String,
    form: MedicineForm.fromWire(json['form'] as String),
  );
}
