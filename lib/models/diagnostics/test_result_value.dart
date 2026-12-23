import '../../enums/diagnostics/value_comparison.dart';

/// Server TestResultValueDto: one number or text of a laboratory result, with the range it was compared with.
class TestResultValue {
  const TestResultValue({
    required this.name,
    required this.comparison,
    this.unit,
    this.low,
    this.high,
    this.number,
    this.text,
  });

  final String name;
  final ValueComparison comparison;
  final String? unit;
  final num? low;
  final num? high;

  /// Either this or [text] is set.
  final num? number;
  final String? text;

  factory TestResultValue.fromJson(Map<String, dynamic> json) => TestResultValue(
    name: json['name'] as String,
    comparison: ValueComparison.fromWire(json['comparison'] as String),
    unit: json['unit'] as String?,
    low: json['low'] as num?,
    high: json['high'] as num?,
    number: json['number'] as num?,
    text: json['text'] as String?,
  );
}
