import 'dart:convert';

/// The visit a tapped alert is about, and whose alert it was.
class VisitAlertTarget {
  const VisitAlertTarget({required this.personId, required this.hospitalId, this.childId});

  final String personId;
  final String hospitalId;

  /// The child, when the person was reminded as a guardian.
  final String? childId;

  String toPayload() => jsonEncode({'personId': personId, 'hospitalId': hospitalId, 'childId': childId});

  /// Null for one this version can't read.
  static VisitAlertTarget? fromPayload(String payload) {
    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      return VisitAlertTarget(
        personId: json['personId'] as String,
        hospitalId: json['hospitalId'] as String,
        childId: json['childId'] as String?,
      );
    } catch (_) {
      return null;
    }
  }
}
