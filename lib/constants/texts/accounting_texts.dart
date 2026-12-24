import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the accountant's screens: the books overview, the journal and the reports.
class AccountingTexts {
  const AccountingTexts._();

  static String get navBooks => texts.accountingNavBooks;
  static String get navJournal => texts.accountingNavJournal;
  static String get navReports => texts.accountingNavReports;

  static String get noOrganization => texts.accountingNoOrganization;
  static String get noOrganizationHint => texts.accountingNoOrganizationHint;
  static String get lockedTitle => texts.accountingLockedTitle;
  static String get lockedHint => texts.accountingLockedHint;

  static String get booksTitle => texts.accountingBooksTitle;
  static String get booksSubtitle => texts.accountingBooksSubtitle;
  static String get notSetUp => texts.accountingNotSetUp;
  static String get notSetUpHint => texts.accountingNotSetUpHint;
  static String get revenue => texts.accountingRevenue;
  static String get expenses => texts.accountingExpenses;
  static String get netResult => texts.accountingNetResult;
  static String get cashAndBank => texts.accountingCashAndBank;
  static String get entriesPosted => texts.accountingEntriesPosted;
  static String get drafts => texts.accountingDrafts;
  static String versus(String month) => texts.accountingVersus(isolate(month));
  static String get topRevenue => texts.accountingTopRevenue;
  static String get topExpenses => texts.accountingTopExpenses;
  static String get nothingYet => texts.accountingNothingYet;

  static String get journalTitle => texts.accountingJournalTitle;
  static String get journalSubtitle => texts.accountingJournalSubtitle;
  static String get journalEmpty => texts.accountingJournalEmpty;
  static String get allHospitals => texts.accountingAllHospitals;
  static String get debit => texts.accountingDebit;
  static String get credit => texts.accountingCredit;
  static String get draft => texts.accountingDraft;
  static String get posted => texts.accountingPosted;
  static String get reversed => texts.accountingReversed;

  static String get reportsTitle => texts.accountingReportsTitle;
  static String get reportsSubtitle => texts.accountingReportsSubtitle;
  static String get trialBalance => texts.accountingTrialBalance;
  static String get incomeStatement => texts.accountingIncomeStatement;
  static String get balanceSheet => texts.accountingBalanceSheet;
}
