import 'package:intl/intl.dart';

final _amount = NumberFormat('#,##0.###', 'en');

/// '10', '2.5' or '1,250.125': an amount of medicine without needless zeros.
String formatAmount(num value) => _amount.format(value);
