import '../../l10n/texts.dart';

const _start = '\u2068';
const _end = '\u2069';

/// Keeps a value such as '17 g/dL' in its own order inside an Arabic sentence, where the number would otherwise move
/// behind the unit.
String isolate(String value) => texts.localeName == 'ar' ? '$_start$value$_end' : value;

/// Between the parts of a list; Arabic has its own comma.
String get listSeparator => texts.localeName == 'ar' ? '، ' : ', ';
