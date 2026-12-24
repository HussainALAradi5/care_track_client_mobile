import '../../l10n/texts.dart';

/// Text of My payslips.
class PayslipTexts {
  const PayslipTexts._();

  static String get nav => texts.payslipNav;
  static String get title => texts.payslipTitle;
  static String get subtitle => texts.payslipSubtitle;
  static String get emptyTitle => texts.payslipEmptyTitle;
  static String get emptyHint => texts.payslipEmptyHint;
  static String get net => texts.payslipNet;
  static String get basic => texts.payslipBasic;
  static String get allowances => texts.payslipAllowances;
  static String get deductions => texts.payslipDeductions;
  static String get adjustments => texts.payslipAdjustments;
  static String get lines => texts.payslipLines;
  static String days(int days) => texts.payslipDays(days);
  static String unpaidLeave(int days) => texts.payslipUnpaidLeave(PayslipTexts.days(days));
  static String absent(int days) => texts.payslipAbsent(PayslipTexts.days(days));
}
