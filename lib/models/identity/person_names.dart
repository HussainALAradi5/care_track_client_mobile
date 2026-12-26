/// The parts of a name, as the server takes them.
class PersonNames {
  const PersonNames({this.first = '', this.middle = '', this.family = ''});

  final String first;
  final String middle;
  final String family;

  /// The middle name may be missing.
  bool get isComplete => first.trim().isNotEmpty && family.trim().isNotEmpty;

  PersonNames copyWith({String? first, String? middle, String? family}) =>
      PersonNames(first: first ?? this.first, middle: middle ?? this.middle, family: family ?? this.family);

  Map<String, dynamic> toJson() => {
    'firstName': first.trim(),
    'middleName': middle.trim().isEmpty ? null : middle.trim(),
    'familyName': family.trim(),
  };
}
