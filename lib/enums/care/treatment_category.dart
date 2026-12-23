/// Mirrors the server's TreatmentType: the kind of a treatment on the hospital's list.
enum TreatmentCategory {
  consultation('CONSULTATION'),
  procedure('PROCEDURE'),
  imaging('IMAGING'),
  laboratory('LABORATORY'),
  emergency('EMERGENCY'),
  therapy('THERAPY');

  const TreatmentCategory(this.wire);
  final String wire;

  static TreatmentCategory fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
