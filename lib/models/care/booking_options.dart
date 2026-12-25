import 'booking_day.dart';
import 'open_time.dart';

/// Server BookingOptionsDto: what a patient needs to choose a time at one hospital.
class BookingOptions {
  const BookingOptions({
    required this.price,
    required this.timeZone,
    required this.is24Hours,
    required this.days,
    required this.openTimes,
  });

  /// In BHD: 0 is free; null when a private hospital has no price yet and can't be booked.
  final double? price;
  final String timeZone;
  final bool is24Hours;
  final List<BookingDay> days;
  final List<OpenTime> openTimes;

  factory BookingOptions.fromJson(Map<String, dynamic> json) => BookingOptions(
    price: (json['price'] as num?)?.toDouble(),
    timeZone: json['timeZone'] as String,
    is24Hours: json['is24Hours'] as bool,
    days: [for (final day in json['days'] as List) BookingDay.fromJson(day as Map<String, dynamic>)],
    openTimes: [for (final time in json['openTimes'] as List) OpenTime.fromJson(time as Map<String, dynamic>)],
  );
}
