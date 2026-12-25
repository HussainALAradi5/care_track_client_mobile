/// Server BookingDayDto: one day on the hospital's own calendar; a closed one says why and where to go instead.
class BookingDay {
  const BookingDay({
    required this.date,
    required this.utcOffsetMinutes,
    this.closed = false,
    this.closedReason,
    this.referralHospitalName,
  });

  /// '2026-12-16'
  final String date;

  /// How far the hospital's clock is ahead of UTC on this day.
  final int utcOffsetMinutes;
  final bool closed;
  final String? closedReason;
  final String? referralHospitalName;

  factory BookingDay.fromJson(Map<String, dynamic> json) => BookingDay(
    date: json['date'] as String,
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num).toInt(),
    closed: json['closed'] as bool,
    closedReason: json['closedReason'] as String?,
    referralHospitalName: json['referralHospitalName'] as String?,
  );
}
