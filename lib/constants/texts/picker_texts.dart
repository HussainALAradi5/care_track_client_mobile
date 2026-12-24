import '../../l10n/texts.dart';
import '../../enums/ui/picker_style.dart';

/// Text of the date and time pickers and of the Picker style setting.
class PickerTexts {
  const PickerTexts._();

  static String get done => texts.pickerDone;
  static String get cancel => texts.pickerCancel;
  static String get previousMonth => texts.pickerPreviousMonth;
  static String get nextMonth => texts.pickerNextMonth;
  static String get pickerStyle => texts.pickerPickerStyle;
  static String get pickerStyleHint => texts.pickerPickerStyleHint;
  static String get saved => texts.pickerSaved;
  static String get deviceDefault => texts.pickerDeviceDefault;
  static String get deviceDefaultHint => texts.pickerDeviceDefaultHint;

  static String label(PickerStyle style) => switch (style) {
    PickerStyle.iphone => 'iPhone',
    PickerStyle.android => texts.pickerLabel,
    PickerStyle.smooth => texts.pickerLabel2,
  };

  static String hint(PickerStyle style) => switch (style) {
    PickerStyle.iphone => texts.pickerHint,
    PickerStyle.android => texts.pickerHint2,
    PickerStyle.smooth => texts.pickerHint3,
  };
}
