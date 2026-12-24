import '../../constants/texts/accounting_texts.dart';

/// The statements the reports screen offers; [path] is the server's report path.
enum ReportKind {
  trialBalance('trial-balance', asOf: true),
  incomeStatement('income-statement', asOf: false),
  balanceSheet('balance-sheet', asOf: true);

  const ReportKind(this.path, {required this.asOf});
  final String path;

  String get label => switch (this) {
    trialBalance => AccountingTexts.trialBalance,
    incomeStatement => AccountingTexts.incomeStatement,
    balanceSheet => AccountingTexts.balanceSheet,
  };

  /// As-of statements take one date; the others a range.
  final bool asOf;
}
