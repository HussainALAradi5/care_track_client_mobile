import '../../constants/texts/common_texts.dart';

const _monthsInYear = 12;

/// Doctors say the age of the youngest in months.
const _saidInMonths = 24;

int _monthsOn(DateTime birthDate, DateTime day) {
  final months = (day.year - birthDate.year) * _monthsInYear + day.month - birthDate.month;
  final full = day.day < birthDate.day ? months - 1 : months;
  return full < 0 ? 0 : full;
}

/// Full years.
int ageOn(DateTime birthDate, DateTime day) => _monthsOn(birthDate, day) ~/ _monthsInYear;

/// "7 years", or "5 months" in the first two years.
String ageText(DateTime birthDate, DateTime day) {
  final months = _monthsOn(birthDate, day);
  return months < _saidInMonths ? CommonTexts.months(months) : CommonTexts.years(months ~/ _monthsInYear);
}
