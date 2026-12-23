import '../../constants/prescription_rules.dart';

final _days = RegExp(r'^\d{1,3}$');

/// A comma counts as the decimal sign only where it can't be read as thousands: '1,000' is refused, never taken as 1.
final _amount = RegExp(r'^\d{1,9}(\.\d{1,3}|,\d{1,2})?$');

/// The days typed, or null when they are not a whole number the server takes.
int? parseDays(String text) {
  final value = _days.hasMatch(text.trim()) ? int.parse(text.trim()) : 0;
  return value >= 1 && value <= PrescriptionRules.maxDays ? value : null;
}

/// The amount typed, or null when it is not above zero with at most three decimals.
num? parseAmount(String text) {
  if (!_amount.hasMatch(text.trim())) return null;
  final value = num.parse(text.trim().replaceFirst(',', '.'));
  return value > 0 ? value : null;
}
