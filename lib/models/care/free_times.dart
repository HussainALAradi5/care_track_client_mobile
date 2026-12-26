import 'booking_options.dart';
import 'open_time.dart';
import 'own_time.dart';

/// Server FreeTimesDto: when the hospital is open, and when one doctor can really be booked in that.
class FreeTimes {
  const FreeTimes({required this.options, required this.free, required this.own});

  final BookingOptions options;
  final List<OpenTime> free;
  final List<OwnTime> own;

  factory FreeTimes.fromJson(Map<String, dynamic> json) => FreeTimes(
    options: BookingOptions.fromJson(json),
    free: [for (final time in json['freeTimes'] as List) OpenTime.fromJson(time as Map<String, dynamic>)],
    own: [for (final time in json['own'] as List) OwnTime.fromJson(time as Map<String, dynamic>)],
  );
}
