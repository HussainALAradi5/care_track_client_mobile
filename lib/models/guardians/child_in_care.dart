import 'my_child.dart';

/// A child the person may act for, at one or more hospitals.
class ChildInCare {
  const ChildInCare({required this.id, required this.name, required this.birthDate, required this.organizationIds});

  final String id;
  final String name;
  final DateTime birthDate;
  final Set<String> organizationIds;

  /// One entry for each child, with every Organization that let the person act.
  static List<ChildInCare> of(List<MyChild> children) {
    final found = <String, ChildInCare>{};
    for (final child in children) {
      final id = child.childId;
      if (id == null || !child.isConfirmed) continue;
      found[id] = ChildInCare(
        id: id,
        name: child.childName,
        birthDate: child.birthDate,
        organizationIds: {...?found[id]?.organizationIds, child.organizationId},
      );
    }
    return found.values.toList();
  }
}
