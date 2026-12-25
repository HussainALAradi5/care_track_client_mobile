/// Server OpenTimeDto: a stretch of time without a break in which a hospital is open.
class OpenTime {
  const OpenTime({required this.startsAt, required this.endsAt});

  final DateTime startsAt;
  final DateTime endsAt;

  factory OpenTime.fromJson(Map<String, dynamic> json) =>
      OpenTime(startsAt: DateTime.parse(json['startsAt'] as String), endsAt: DateTime.parse(json['endsAt'] as String));
}
