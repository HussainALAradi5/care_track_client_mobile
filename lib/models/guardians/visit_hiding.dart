/// Server VisitHidingDto: whether a visit is kept from the guardians, for the care team only.
class VisitHiding {
  const VisitHiding({required this.isHidden, required this.reason, required this.canChange});

  final bool isHidden;
  final String? reason;
  final bool canChange;

  factory VisitHiding.fromJson(Map<String, dynamic> json) => VisitHiding(
    isHidden: json['hidden'] as bool,
    reason: json['reason'] as String?,
    canChange: json['canChange'] as bool,
  );
}
