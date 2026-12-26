// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get identityFirstName => 'الاسم الأول';

  @override
  String get identityMiddleName => 'الاسم الأوسط';

  @override
  String get identityFamilyName => 'اسم العائلة';

  @override
  String get identityNameHint => 'أدخلوا أسماءكم كما هي في بطاقة الهوية.';

  @override
  String get identityAskQuestion => 'هل أعطاكم أحد المستشفيات رمزًا؟';

  @override
  String get identityAskHint => 'تجدونه في الورقة التي طبعها لكم الاستقبال. وهو يفتح السجل الموجود لدى المستشفى.';

  @override
  String get identityHaveCode => 'لدي رمز';

  @override
  String get identityNoCode => 'ليس لدي رمز';

  @override
  String get identityCode => 'الرمز';

  @override
  String get identityCodeHint => 'عشرة أحرف وأرقام';

  @override
  String get identityBirthDate => 'تاريخ الميلاد';

  @override
  String get identityOpen => 'فتح سجلي';

  @override
  String get identityOpened => 'مرحبًا بكم في CareTrack. تم فتح سجلكم.';

  @override
  String get identityWantsBoth => 'أدخلوا الرمز وتاريخ ميلادكم.';

  @override
  String get identityNameTitle => 'اسمكم';

  @override
  String get identityNameSave => 'حفظ الاسم';

  @override
  String get identityNameSaved => 'تم حفظ الاسم.';

  @override
  String get identityNameLocked => 'تم التحقق منه ببطاقة هويتكم. اطلبوا من الاستقبال تغييره.';

  @override
  String get identityBringCard => 'أحضروا بطاقة هويتكم في زيارتكم القادمة.';

  @override
  String get identityCardChecked => 'تم التحقق من بطاقة الهوية';

  @override
  String identityCprEnd(String digits) {
    return 'ينتهي الرقم الشخصي بـ $digits';
  }

  @override
  String get notificationTypeLabelsHospitalJoined => 'التسجيل في مستشفى';

  @override
  String get notificationSentencesHospitalJoined => 'تم تسجيلكم في مستشفى';

  @override
  String get serverErrorNameChecked => 'اطلبوا من المستشفى تغيير هذا الاسم.';

  @override
  String get serverErrorSignInCodeInvalid =>
      'هذا الرمز لا يعمل. تحققوا منه ومن تاريخ ميلادكم، أو اطلبوا رمزًا جديدًا من الاستقبال.';

  @override
  String get notificationTypeLabelsVisitReminder => 'تذكير بزيارة';

  @override
  String get notificationSentencesVisitReminder => 'لديكم زيارة قريبة';

  @override
  String get reminderChannel => 'تذكيرات الزيارات';

  @override
  String get reminderQuietChannel => 'تذكيرات الزيارات في ساعات الهدوء';

  @override
  String get reminderAlertTitle => 'تذكير بزيارة';

  @override
  String get moveMove => 'تغيير الوقت';

  @override
  String get moveTitle => 'تغيير وقت هذه الزيارة';

  @override
  String get moveSubtitle => 'اختاروا وقتًا آخر مع الطبيب نفسه، ثم يؤكده المستشفى.';

  @override
  String get moveNow => 'زيارتكم الآن';

  @override
  String get moveNewTime => 'الوقت الجديد';

  @override
  String get moveChooseTime => 'اختاروا وقتًا من الأعلى';

  @override
  String moveStays(String time) {
    return 'تبقى زيارتكم في $time كما هي حتى يؤكد المستشفى الوقت الجديد.';
  }

  @override
  String get moveSend => 'طلب تغيير الوقت';

  @override
  String get moveSent => 'تم إرسال الطلب. تبقى زيارتكم كما هي حتى يؤكد المستشفى الوقت الجديد.';

  @override
  String get moveNotMovable => 'لا يمكن تغيير وقت هذه الزيارة';

  @override
  String get moveNotMovableHint => 'لقد تغيّرت الزيارة، أو انتهت مهلة إلغائها أو تغيير وقتها.';

  @override
  String get moveKeep => 'الإبقاء على الوقت القديم';

  @override
  String moveAsked(String time) {
    return 'طلبتم نقل هذه الزيارة إلى $time';
  }

  @override
  String get moveWithdraw => 'سحب';

  @override
  String get moveWithdrawTitle => 'سحب هذا الطلب؟';

  @override
  String get moveWithdrawBody => 'تبقى زيارتكم في الوقت القديم.';

  @override
  String get moveCancelBody => 'ينتهي أيضًا طلبكم لوقت آخر. أخبروا المستشفى بالسبب، ليتمكن من إتاحة الوقت لشخص آخر.';

  @override
  String moveMovedTo(String time) {
    return 'نُقلت إلى $time';
  }

  @override
  String moveFrom(String time) {
    return 'بدلًا من $time';
  }

  @override
  String get moveConfirmTitle => 'تغيير وقت هذه الزيارة؟';

  @override
  String moveConfirmBody(String time) {
    return 'يصبح وقت الزيارة في $time متاحًا بعد ذلك.';
  }

  @override
  String get moveConfirmed => 'تم تغيير وقت الزيارة. سيُبلَّغ المريض بذلك.';

  @override
  String get moveRejectBody => 'تبقى الزيارة كما هي. يرى المريض السبب الذي تكتبونه.';

  @override
  String get notificationSentencesVisitMoved => 'تم تغيير وقت زيارتكم';

  @override
  String get notificationTypeLabelsVisitMoved => 'تغيير وقت زيارة';

  @override
  String get notificationSentencesVisitNotMoved => 'تبقى زيارتكم في الوقت القديم';

  @override
  String get notificationTypeLabelsVisitNotMoved => 'لم يتغير وقت الزيارة';

  @override
  String get notificationSentencesAppointmentMoved => 'تم تغيير وقت زيارة';

  @override
  String get notificationTypeLabelsAppointmentMoved => 'تغيير وقت زيارة مريض';

  @override
  String get commonErrorCodesMoveAlreadyRequested => 'لقد طلبتم بالفعل تغيير وقت هذه الزيارة.';

  @override
  String get commonErrorCodesSameTime => 'الزيارة في هذا الوقت بالفعل. اختاروا وقتًا آخر.';

  @override
  String reminderHospitalTime(String time) {
    return '$time (بتوقيت المستشفى)';
  }

  @override
  String reminderTwoDays(String time) {
    return 'لديكم زيارة بعد يومين، الساعة $time. ما زال بإمكانكم تغيير وقتها أو إلغاؤها.';
  }

  @override
  String reminderTomorrow(String time) {
    return 'لديكم زيارة غدًا الساعة $time.';
  }

  @override
  String reminderChildTwoDays(String time) {
    return 'لدى طفل ترعونه زيارة بعد يومين، الساعة $time. ما زال بإمكانكم تغيير وقتها أو إلغاؤها.';
  }

  @override
  String reminderChildTomorrow(String time) {
    return 'لدى طفل ترعونه زيارة غدًا الساعة $time.';
  }

  @override
  String get reminderOfferTitle => 'هل نذكّركم بزياراتكم؟';

  @override
  String get reminderOfferMessage =>
      'يمكن لهاتفكم تذكيركم قبل الزيارة بمساءين وفي المساء السابق لها، حتى عندما يكون CareTrack مغلقًا. يظهر الوقت فقط، دون أسماء أو اسم المستشفى. سيطلب منكم الهاتف السماح بذلك.';

  @override
  String get reminderOfferAccept => 'ذكّروني';

  @override
  String get reminderOfferDecline => 'ليس الآن';

  @override
  String get reminderStatusOn => 'يعرض هذا الهاتف تذكيرات الزيارات';

  @override
  String get reminderStatusOff => 'لا يعرض هذا الهاتف تذكيرات الزيارات';

  @override
  String get reminderTurnOn => 'تشغيل';

  @override
  String get paymentTitle => 'المدفوعات';

  @override
  String get paymentSubtitle => 'ما بقي للدفع، وإيصالاتكم.';

  @override
  String get paymentToPay => 'المستحق';

  @override
  String get paymentWhere => 'ادفعوا في استقبال المستشفى.';

  @override
  String get paymentNothing => 'لا يوجد ما يُدفع';

  @override
  String get paymentReceipts => 'الإيصالات';

  @override
  String get paymentNoReceipts => 'لا توجد إيصالات بعد';

  @override
  String get paymentNoReceiptsHint => 'تظهر الإيصالات هنا بعد أن تدفعوا في مستشفى.';

  @override
  String get paymentReceipt => 'الإيصال';

  @override
  String get paymentPatient => 'المريض';

  @override
  String get paymentDate => 'التاريخ';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get paymentReference => 'رقم القسيمة';

  @override
  String get paymentTakenBy => 'استلمها';

  @override
  String get paymentTotal => 'مجموع المدفوع';

  @override
  String get paymentGivenBack => 'المُعاد';

  @override
  String get paymentStillOpen => 'المتبقي للدفع اليوم';

  @override
  String get paymentCancelled => 'ملغى';

  @override
  String get paymentCancelledNote => 'أُدخل هذا الإيصال بالخطأ ولا يُحتسب.';

  @override
  String get paymentRefunded => 'أُعيد مال';

  @override
  String get paymentConsultation => 'استشارة';

  @override
  String get paymentMedicine => 'دواء';

  @override
  String get paymentCash => 'نقدًا';

  @override
  String get paymentCard => 'بطاقة';

  @override
  String get paymentBankTransfer => 'تحويل مصرفي';

  @override
  String paymentOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة مفتوحة',
      many: '$count دفعة مفتوحة',
      few: '$count دفعات مفتوحة',
      two: 'دفعتان مفتوحتان',
      one: 'دفعة واحدة مفتوحة',
      zero: '$count مدفوعات مفتوحة',
    );
    return '$_temp0';
  }

  @override
  String paymentAmount(String amount) {
    return '$amount د.ب';
  }

  @override
  String paymentLeftOf(String left, String all) {
    return '$left من $all د.ب';
  }

  @override
  String get notificationTypeLabelsPaymentCancelled => 'أُلغيت الدفعة';

  @override
  String get notificationSentencesPaymentCancelled => 'أُدخلت دفعة بالخطأ وأُلغيت';

  @override
  String get serverErrorPaymentReceiptCancelled => 'أُلغي هذا الإيصال.';

  @override
  String get serverErrorPaymentReceiptCancelTooLate =>
      'لا يمكن إلغاء الإيصال إلا في يوم الدفع. أعيدوا المال بدلًا من ذلك.';

  @override
  String get serverErrorPaymentReceiptHasRefund => 'أُعيد مال من هذا الإيصال، لذلك لا يمكن إلغاؤه.';

  @override
  String get serverErrorPaymentReceiptNotFound => 'الإيصال غير موجود.';

  @override
  String get accountingNavBooks => 'الدفاتر';

  @override
  String get accountingNavJournal => 'دفتر اليومية';

  @override
  String get accountingNavReports => 'التقارير';

  @override
  String get accountingNoOrganization => 'ليس لحسابكم دور على مستوى المؤسسة بعد.';

  @override
  String get accountingNoOrganizationHint => 'يمنح مسؤول النظام دور المحاسب لمؤسسة.';

  @override
  String get accountingLockedTitle => 'غير متاح لدوركم';

  @override
  String get accountingLockedHint => 'تواصلوا مع مسؤول النظام إذا كنتم بحاجة إلى هذه الشاشة.';

  @override
  String get accountingBooksTitle => 'الدفاتر';

  @override
  String get accountingBooksSubtitle => 'سير الشهر الحالي مقارنة بالشهر السابق.';

  @override
  String get accountingNotSetUp => 'لم يتم إعداد الدفاتر بعد';

  @override
  String get accountingNotSetUpHint => 'قوموا بإعدادها على الويب: يُنشئ ذلك دليل الحسابات ويفتح هذه السنة.';

  @override
  String get accountingRevenue => 'الإيرادات';

  @override
  String get accountingExpenses => 'المصروفات';

  @override
  String get accountingNetResult => 'صافي النتيجة';

  @override
  String get accountingCashAndBank => 'النقد والبنك';

  @override
  String get accountingEntriesPosted => 'القيود المرحّلة';

  @override
  String get accountingDrafts => 'المسودات المنتظرة';

  @override
  String accountingVersus(Object month) {
    return 'مقارنة بـ $month';
  }

  @override
  String get accountingTopRevenue => 'أكبر الإيرادات';

  @override
  String get accountingTopExpenses => 'أكبر المصروفات';

  @override
  String get accountingNothingYet => 'لم يتم ترحيل أي قيد هذا الشهر بعد.';

  @override
  String get accountingJournalTitle => 'دفتر اليومية';

  @override
  String get accountingJournalSubtitle => 'القيود المرحّلة والمسودات، الأحدث أولًا. اكتبوها ورحّلوها على الويب.';

  @override
  String get accountingJournalEmpty => 'لا توجد قيود يومية بعد.';

  @override
  String get accountingAllHospitals => 'المؤسسة بأكملها';

  @override
  String get accountingDebit => 'مدين';

  @override
  String get accountingCredit => 'دائن';

  @override
  String get accountingDraft => 'مسودة';

  @override
  String get accountingPosted => 'مرحّل';

  @override
  String get accountingReversed => 'معكوس';

  @override
  String get accountingReportsTitle => 'التقارير';

  @override
  String get accountingReportsSubtitle => 'القوائم المالية من القيود المرحّلة، حتى اليوم (الدخل لهذه السنة).';

  @override
  String get accountingTrialBalance => 'ميزان المراجعة';

  @override
  String get accountingIncomeStatement => 'قائمة الدخل';

  @override
  String get accountingBalanceSheet => 'الميزانية العمومية';

  @override
  String get allergyTitle => 'الحساسية';

  @override
  String get allergyNoneKnown => 'لا توجد حساسية معروفة';

  @override
  String get allergyNotAsked => 'لم يسأل أحد عن الحساسية';

  @override
  String get allergyNotAskedMine => 'أخبروا الطبيب أو الممرض عن أي حساسية لديكم.';

  @override
  String get allergyLoadFailed => 'تعذر تحميل بيانات الحساسية';

  @override
  String allergyRecorded(Object active) {
    return 'الحساسية: $active';
  }

  @override
  String allergyConfirmedBy(Object name, Object day) {
    return 'تم السؤال من قبل $name بتاريخ $day';
  }

  @override
  String allergyRecordedBy(Object name, Object day) {
    return 'تم التسجيل من قبل $name بتاريخ $day';
  }

  @override
  String get allergyAdd => 'إضافة حساسية';

  @override
  String get allergyAdded => 'تم تسجيل الحساسية.';

  @override
  String get allergyKind => 'ما هي؟';

  @override
  String get allergyKindsIngredient => 'مادة فعالة في دواء';

  @override
  String get allergyKindsGroup => 'مجموعة مواد فعالة';

  @override
  String get allergyKindsWritten => 'ليس دواءً';

  @override
  String get allergyChooseIngredient => 'اختاروا مادة فعالة';

  @override
  String get allergyChooseGroup => 'اختاروا مجموعة';

  @override
  String get allergyName => 'الاسم';

  @override
  String get allergyWrittenHint => 'الاسم المكتوب، مثل اللاتكس، لا يمكن مقارنته بالأدوية.';

  @override
  String get allergyReaction => 'رد الفعل التحسسي (اختياري)';

  @override
  String get allergySeverity => 'الشدة';

  @override
  String get allergySeveritiesMild => 'خفيفة';

  @override
  String get allergySeveritiesModerate => 'متوسطة';

  @override
  String get allergySeveritiesSevere => 'شديدة';

  @override
  String get allergySeveritiesUnknown => 'الشدة غير معروفة';

  @override
  String get allergyClose => 'إغلاق الحساسية';

  @override
  String get allergyCloseHint => 'لحساسية كانت خاطئة أو انتهت. تتوقف عن منع الأدوية وتبقى قابلة للقراءة.';

  @override
  String get allergyReason => 'السبب';

  @override
  String get allergyClosed => 'مغلقة';

  @override
  String get allergyClosedDone => 'تم إغلاق الحساسية.';

  @override
  String allergyClosedBy(Object name, Object day) {
    return 'تم الإغلاق من قبل $name بتاريخ $day';
  }

  @override
  String allergyCloseReason(Object reason) {
    return 'السبب: $reason';
  }

  @override
  String get allergyConfirmNone => 'تأكيد عدم وجود حساسية معروفة';

  @override
  String get allergyConfirmNoneHint => 'فقط عندما يُسأل المريض ولا يعلم بوجود أي حساسية. يُحفظ اسمكم مع الإجابة.';

  @override
  String get allergyConfirmedNone => 'تم تأكيد عدم وجود حساسية معروفة.';

  @override
  String allergyMatch(Object allergies) {
    return 'حساسية: $allergies';
  }

  @override
  String allergyRelated(Object allergies) {
    return 'مرتبط بحساسية: $allergies';
  }

  @override
  String get allergyNoIngredients => 'لم يتم التحقق: لا توجد مواد فعالة مسجلة لهذا الدواء بعد';

  @override
  String get allergyNotCheckedNotAsked => 'لم يتم التحقق: لم يسأل أحد هذا المريض عن الحساسية';

  @override
  String get allergyNoMatch => 'لا يطابق أي حساسية مسجلة';

  @override
  String allergyNoMatch2(Object written) {
    return 'لا يوجد تطابق، لكن لم تتم مقارنة: $written';
  }

  @override
  String get allergyCheckFailed => 'تعذر التحقق من هذا الدواء';

  @override
  String get allergyWhyNeeded => 'لماذا لا يزال هذا الدواء ضروريًا؟';

  @override
  String get allergyWhyNeededHint => 'يرى الصيدلي هذا أيضًا.';

  @override
  String get allergyReasonOutdated => 'كتبتم هذا قبل تسجيل حساسية أخرى. اقرؤوا بيانات الحساسية مرة أخرى.';

  @override
  String get allergyReasonKeep => 'السبب لا يزال قائمًا';

  @override
  String allergyPrescribedAnyway(Object reason) {
    return 'وُصف رغم وجود حساسية: $reason';
  }

  @override
  String get allergyChecking => 'يجري التحقق من الحساسية. يمكنكم وصف الأدوية بعد ذلك.';

  @override
  String get allergyCannotCheck => 'لا يمكن التحقق من الحساسية الآن، لذلك لا يمكن وصف أي شيء.';

  @override
  String get allergyReasonNeeded => 'اكتبوا سبب استمرار الحاجة إلى كل دواء يطابق حساسية، أو غيّروه.';

  @override
  String get appointmentListTitle => 'المواعيد';

  @override
  String get appointmentEmpty => 'لا توجد مواعيد بعد.';

  @override
  String get appointmentEmptyHint => 'عندما يؤكد المستشفى الطلب، يصبح موعدًا.';

  @override
  String get appointmentCancel => 'إلغاء';

  @override
  String get appointmentCancelTitle => 'إلغاء هذا الموعد؟';

  @override
  String get appointmentCancelBody => 'أخبروا المستشفى بالسبب، ليتمكن من إتاحة الوقت لشخص آخر.';

  @override
  String get appointmentCancelConfirm => 'إلغاء الموعد';

  @override
  String get appointmentCancelReason => 'السبب';

  @override
  String get appointmentCancelled => 'تم إلغاء الموعد.';

  @override
  String get appointmentCancelWindow => 'الإلغاء المجاني';

  @override
  String get appointmentCancelWindowClosed => 'انتهت مهلة الإلغاء';

  @override
  String get appointmentStepRequested => 'تم الطلب';

  @override
  String get appointmentStepConfirmed => 'مؤكد';

  @override
  String get appointmentStepCheckedIn => 'تم تسجيل الوصول';

  @override
  String get appointmentStepCompleted => 'اكتملت الزيارة';

  @override
  String get appointmentStepCancelled => 'ملغى';

  @override
  String get appointmentStepMissed => 'فائت';

  @override
  String get appointmentStepNotSeen => 'لم تتم المعاينة';

  @override
  String get attendanceNav => 'الحضور';

  @override
  String get attendanceTitle => 'الحضور';

  @override
  String get attendanceSubtitle => 'سجلوا الدخول للعمل عند البدء والخروج عند المغادرة، في المستشفى الذي تعملون فيه.';

  @override
  String get attendanceNotAssigned => 'أنتم لا تعملون في هذا المستشفى، لذلك لا يوجد ما تسجلون الدخول إليه هنا.';

  @override
  String get attendanceNoHours => 'لم يحدد مستشفاكم ساعات العمل بعد.';

  @override
  String get attendanceOffDay => 'اليوم ليس يوم عمل هنا.';

  @override
  String attendanceOnShift(Object time) {
    return 'لديكم مناوبة اليوم في $time.';
  }

  @override
  String attendanceOnLeave(Object type) {
    return 'أنتم اليوم في إجازة: $type.';
  }

  @override
  String get attendanceClockIn => 'تسجيل الدخول للعمل';

  @override
  String get attendanceClockOut => 'تسجيل الخروج من العمل';

  @override
  String get attendanceClockedIn => 'تم تسجيل الدخول للعمل. نتمنى لكم يومًا سعيدًا.';

  @override
  String get attendanceClockedOut => 'تم تسجيل الخروج من العمل. إلى اللقاء.';

  @override
  String attendanceInAt(Object time) {
    return 'الدخول: $time';
  }

  @override
  String attendanceOutAt(Object time) {
    return 'الخروج: $time';
  }

  @override
  String attendanceLate(Object minutes) {
    return 'التأخير: $minutes';
  }

  @override
  String attendanceWorked(Object minutes) {
    return 'مدة العمل: $minutes';
  }

  @override
  String get attendanceHistoryTitle => 'آخر أسبوعين';

  @override
  String get attendanceNoHistory => 'لا توجد أيام بعد.';

  @override
  String get attendanceTeamTitle => 'فريقي اليوم';

  @override
  String get attendanceTeamLead => 'الأشخاص التابعون لكم إداريًا في هذا المستشفى.';

  @override
  String attendanceExpected(Object time) {
    return 'المتوقع: $time';
  }

  @override
  String attendanceHoursMinutes(Object hours, Object rest) {
    return '$hours س $rest د';
  }

  @override
  String attendanceMinutes(Object minutes) {
    return '$minutes د';
  }

  @override
  String get attendanceWeekDays1 => 'الأحد';

  @override
  String get attendanceWeekDays2 => 'الاثنين';

  @override
  String get attendanceWeekDays3 => 'الثلاثاء';

  @override
  String get attendanceWeekDays4 => 'الأربعاء';

  @override
  String get attendanceWeekDays5 => 'الخميس';

  @override
  String get attendanceWeekDays6 => 'الجمعة';

  @override
  String get attendanceWeekDays7 => 'السبت';

  @override
  String get bookingWizardTitle => 'حجز زيارة';

  @override
  String get bookingStepHospital => 'المستشفى';

  @override
  String get bookingStepClinician => 'الطبيب';

  @override
  String get bookingStepTime => 'الوقت';

  @override
  String get bookingStepReview => 'مراجعة';

  @override
  String get bookingNoHospitals => 'لستم مسجلين في أي مستشفى بعد.';

  @override
  String get bookingNoHospitalsHint => 'ابحثوا عن مستشفى قريب منكم وسجلوا فيه كمرضى، أو اسألوا الاستقبال فيه.';

  @override
  String get bookingOtherHospital => 'البحث عن مستشفى آخر';

  @override
  String get bookingNoPrice => 'لم تحدد هذه العيادة سعرها بعد، لذلك لا يمكن الحجز فيها.';

  @override
  String get bookingSearchDoctor => 'البحث عن طبيب';

  @override
  String get bookingYourDoctor => 'طبيبكم';

  @override
  String get bookingNoDoctors => 'لا يوجد أطباء هنا بعد';

  @override
  String get bookingNoDoctorsHint => 'لا يوجد في هذا المستشفى أطباء يمكن الحجز لديهم.';

  @override
  String get bookingNoDoctorMatch => 'لا يوجد طبيب مطابق';

  @override
  String get bookingNoDoctorMatchHint => 'جربوا اسمًا آخر.';

  @override
  String get bookingClosedDay => 'مغلقة';

  @override
  String get bookingPrice => 'السعر';

  @override
  String bookingClosed(String reason) {
    return 'مغلق: $reason';
  }

  @override
  String bookingGoInstead(String hospital) {
    return 'يمكنكم التوجه إلى $hospital بدلًا منه.';
  }

  @override
  String bookingZoneNote(String zone) {
    return 'الأوقات بحسب توقيت المستشفى: $zone';
  }

  @override
  String get priceNotSet => 'لم يُحدَّد السعر بعد';

  @override
  String get priceFreeConsultation => 'استشارة مجانية';

  @override
  String get priceFree => 'مجاني';

  @override
  String priceConsultation(String amount) {
    return 'الاستشارة $amount د.ب';
  }

  @override
  String pricePaidThere(String amount) {
    return '$amount د.ب، تُدفع في المستشفى';
  }

  @override
  String appointmentCancelledByStaff(String reason) {
    return 'ألغى المستشفى هذه الزيارة: $reason';
  }

  @override
  String appointmentCancelledAsAsked(String reason) {
    return 'أُلغيت بناءً على طلبكم: $reason';
  }

  @override
  String appointmentClosedByHospital(String reason) {
    return 'المستشفى مغلق في ذلك اليوم: $reason';
  }

  @override
  String get appointmentBookAgain => 'الحجز مرة أخرى';

  @override
  String get bookingDuration => 'المدة';

  @override
  String bookingMinutes(Object m) {
    return '$m د';
  }

  @override
  String get bookingReviewNote => 'هذا طلب، ولا بد أن يؤكده المستشفى.';

  @override
  String get bookingSubmit => 'إرسال الطلب';

  @override
  String get bookingYourChoice => 'اختياركم';

  @override
  String get bookingTaken => 'حُجز هذا الوقت قبل قليل. اختاروا وقتًا آخر.';

  @override
  String get bookingOffShift => 'الطبيب لا يعمل في هذا الوقت. اختاروا وقتًا آخر.';

  @override
  String get slotWeekBefore => 'الأسبوع السابق';

  @override
  String get slotWeekAfter => 'الأسبوع التالي';

  @override
  String get slotNext => 'أقرب وقت متاح';

  @override
  String slotFree(Object count) {
    return 'المتاح: $count';
  }

  @override
  String get slotNoneFree => 'لا أوقات';

  @override
  String get slotSelected => 'تم اختياره';

  @override
  String get slotHasOwn => 'لديكم زيارة أو طلب في هذا اليوم';

  @override
  String get slotNothingFree => 'لا توجد أوقات متاحة في هذا اليوم.';

  @override
  String get slotNothingMine => 'ليس لديكم زيارات أو طلبات في هذا اليوم.';

  @override
  String get slotNothingAtAll => 'لا توجد أوقات بعد. اختاروا طبيبًا آخر أو اتصلوا بالمستشفى.';

  @override
  String slotFilterFree(Object count) {
    return 'المتاحة ($count)';
  }

  @override
  String slotFilterAll(Object count) {
    return 'الكل ($count)';
  }

  @override
  String slotFilterMine(Object count) {
    return 'زياراتي ($count)';
  }

  @override
  String get slotMyVisit => 'زيارتي';

  @override
  String get slotMyRequest => 'طلبي';

  @override
  String get slotCurrent => 'الوقت القديم';

  @override
  String get slotUnavailable => 'غير متاح';

  @override
  String get slotMorning => 'الصباح';

  @override
  String get slotAfternoon => 'بعد الظهر';

  @override
  String get slotEvening => 'المساء';

  @override
  String get bookingSubmitted => 'تم إرسال الطلب. سترونه هنا بعد أن يتخذ الموظفون القرار.';

  @override
  String get bookingListTitle => 'طلباتي';

  @override
  String get bookingEmptyList => 'لا توجد طلبات حجز بعد.';

  @override
  String get bookingEmptyListHint => 'احجزوا زيارة وستظهر هنا.';

  @override
  String get bookingBookNow => 'حجز زيارة';

  @override
  String get bookingWithdraw => 'سحب';

  @override
  String get bookingCancelTitle => 'سحب هذا الطلب؟';

  @override
  String get bookingCancelBody => 'لن يراه المستشفى بعد ذلك.';

  @override
  String get bookingCancelled => 'تم سحب الطلب.';

  @override
  String get bookingRejectedBecause => 'السبب المذكور';

  @override
  String get bookingBack => 'رجوع';

  @override
  String get bookingNext => 'متابعة';

  @override
  String get careModeLabel => 'عرض';

  @override
  String get careModeWork => 'العمل';

  @override
  String get careModeCare => 'رعايتي';

  @override
  String get careModeRegister => 'التسجيل كمريض هنا';

  @override
  String get careModeRegistered => 'تم التسجيل هنا';

  @override
  String careModeDone(Object hospital) {
    return 'أنتم مسجلون كمرضى في $hospital.';
  }

  @override
  String get careModeFindHospitals => 'البحث عن مستشفى';

  @override
  String get careModeBackToApp => 'الرجوع إلى CareTrack';

  @override
  String get careModeHospitals => 'مستشفيات قريبة منكم';

  @override
  String get careModeNoResidence => 'لا نعرف مكان سكنكم بعد';

  @override
  String get careModeNoResidenceHint =>
      'استخدموا صفحة البحث عن مستشفى للبحث في كل المستشفيات حسب البلد والمدينة، وسجلوا هناك.';

  @override
  String get chatTitle => 'الرسائل';

  @override
  String get chatEmpty => 'لا توجد محادثات بعد';

  @override
  String get chatEmptyHint => 'ابدؤوا محادثة مع شخص في مستشفاكم.';

  @override
  String get chatNewConversation => 'محادثة جديدة';

  @override
  String get chatChooseHospital => 'المستشفى';

  @override
  String get chatSearchPeople => 'البحث عن أشخاص';

  @override
  String chatAbout(Object name, Object child) {
    return '$name · بشأن $child';
  }

  @override
  String chatGuardianOf(Object child) {
    return 'ولي أمر $child';
  }

  @override
  String get chatPatientSupport => 'مراسلة دعم المرضى';

  @override
  String get chatNoContacts => 'لا يوجد من يمكنكم التواصل معه بعد';

  @override
  String get chatTyping => 'جارٍ الكتابة';

  @override
  String get chatAttach => 'إرفاق ملف';

  @override
  String get chatCheckingFile => 'جارٍ فحص الملف';

  @override
  String get chatUploadFailed => 'تعذر رفع هذا الملف';

  @override
  String get chatRemoveUpload => 'إزالة';

  @override
  String get chatEdit => 'تعديل';

  @override
  String get chatDelete => 'حذف';

  @override
  String get chatHistoryTitle => 'النسخ السابقة';

  @override
  String get chatMute => 'كتم الإشعارات';

  @override
  String get chatUnmute => 'إلغاء كتم الإشعارات';

  @override
  String get chatHide => 'إخفاء المحادثة';

  @override
  String get chatNoRecipients => 'لا يمكن لأحد في هذه المحادثة تلقي الرسائل الآن.';

  @override
  String get chatDuplicateKey => 'تعذر إرسال هذه الرسالة. يرجى كتابتها مرة أخرى.';

  @override
  String get chatNotAtHospital => 'لستم من المنتسبين إلى هذا المستشفى.';

  @override
  String chatSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد $seconds ثانية.',
      many: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد $seconds ثانية.',
      few: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد $seconds ثوانٍ.',
      two: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد ثانيتين.',
      one: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد ثانية واحدة.',
      zero: 'ترسلون بسرعة كبيرة. ستُرسل رسالتكم بعد 0 ثوانٍ.',
    );
    return '$_temp0';
  }

  @override
  String get chatKindsStaff => 'زميل';

  @override
  String get chatKindsPatientCare => 'فريق الرعاية';

  @override
  String get chatKindsPatientSupport => 'دعم المرضى';

  @override
  String get chatOpen => 'فتح الرسائل';

  @override
  String get chatComposerHint => 'اكتبوا رسالة';

  @override
  String get chatSend => 'إرسال';

  @override
  String get chatReply => 'رد';

  @override
  String get chatReplyingTo => 'رد على';

  @override
  String get chatCancel => 'إلغاء';

  @override
  String get chatSending => 'جارٍ الإرسال...';

  @override
  String get chatNotSent => 'لم يتم الإرسال';

  @override
  String get chatRetry => 'إعادة المحاولة';

  @override
  String get chatDeleted => 'تم حذف هذه الرسالة';

  @override
  String get chatEdited => 'معدّلة';

  @override
  String get chatAttachments => 'مرفق';

  @override
  String get chatLoadOlder => 'عرض الرسائل الأقدم';

  @override
  String get chatLoadFailed => 'تعذر تحميل هذه المحادثة.';

  @override
  String get chatDelivered => 'تم التسليم';

  @override
  String get chatRead => 'تمت القراءة';

  @override
  String get chatSent => 'تم الإرسال';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonGenericError => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get commonOffline => 'أنتم غير متصلين بالإنترنت. تحققوا من اتصالكم.';

  @override
  String get commonSessionExpired => 'انتهت جلستكم. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get commonForbidden => 'ليس لديكم صلاحية الوصول إلى هذا.';

  @override
  String get commonSignIn => 'تسجيل الدخول';

  @override
  String get commonSignOut => 'تسجيل الخروج';

  @override
  String get commonSignInIntro => 'سجّلوا الدخول بحساب المستشفى لعرض زياراتكم وحجزها.';

  @override
  String get commonSignInFailed => 'لم يكتمل تسجيل الدخول. يرجى المحاولة مرة أخرى.';

  @override
  String commonSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد $seconds ثانية.',
      many: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد $seconds ثانية.',
      few: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد $seconds ثوانٍ.',
      two: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد ثانيتين.',
      one: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد ثانية واحدة.',
      zero: 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد 0 ثوانٍ.',
    );
    return '$_temp0';
  }

  @override
  String commonYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سنة',
      many: '$years سنة',
      few: '$years سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: '0 سنوات',
    );
    return '$_temp0';
  }

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months شهر',
      many: '$months شهرًا',
      few: '$months أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '0 أشهر',
    );
    return '$_temp0';
  }

  @override
  String commonShortMinutes(Object minutes) {
    return '$minutes د';
  }

  @override
  String commonShortHours(Object hours, Object minutes) {
    return '$hours س $minutes د';
  }

  @override
  String commonShortDays(Object days, Object hours) {
    return '$days ي $hours س';
  }

  @override
  String get commonLanguage => 'اللغة';

  @override
  String get commonLanguageHint => 'تُستخدم على كل جهاز تسجلون الدخول منه.';

  @override
  String get commonLanguageNotSaved => 'تعذر حفظ اللغة في حسابكم. تُستخدم على هذا الجهاز.';

  @override
  String get commonKeep => 'إبقاء';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonToggleTheme => 'التبديل بين المظهر الفاتح والداكن';

  @override
  String get commonHospital => 'المستشفى';

  @override
  String get commonLoadMore => 'تحميل المزيد';

  @override
  String get commonNavHome => 'نظرة عامة';

  @override
  String get commonNavBook => 'حجز';

  @override
  String get commonNavRequests => 'الطلبات';

  @override
  String get commonNavVisits => 'الزيارات';

  @override
  String get commonErrorCodesActingNotAllowed => 'لا يمكنكم القيام بذلك لهذا الطفل هنا.';

  @override
  String get commonErrorCodesBirthDateKnown => 'تاريخ ميلادكم معروف بالفعل. اطلبوا من المستشفى تصحيحه.';

  @override
  String get commonErrorCodesBirthDateRequired => 'يلزم إدخال تاريخ الميلاد أولًا.';

  @override
  String get commonErrorCodesChildIsAdult => 'هذا الشخص في سن تسمح له بإدارة رعايته بنفسه.';

  @override
  String get commonErrorCodesGuardianshipExists => 'سبق أن قدمتم طلبًا لهذا الطفل في هذا المستشفى.';

  @override
  String get commonErrorCodesGuardianshipLimit =>
      'توجد طلبات كثيرة جدًا قيد الانتظار، أو لهذا الطفل أربعة أولياء أمور بالفعل.';

  @override
  String get commonErrorCodesGuardianshipNotFound => 'لم يعد هذا الطلب موجودًا.';

  @override
  String get commonErrorCodesGuardianshipStateInvalid => 'تم اتخاذ قرار بشأن هذا الطلب من قبل أو أنه انتهى.';

  @override
  String get commonErrorCodesUnderAge => 'يتولى أحد الوالدين أو ولي الأمر رعايتكم هنا.';

  @override
  String get commonErrorCodesVisitHidingInvalid => 'لا يمكن إخفاء زيارة عن أولياء الأمور إلا إذا كانت زيارة طفل.';

  @override
  String get commonErrorCodesRateLimited => 'طلبات كثيرة جدًا. حاولوا مرة أخرى بعد قليل.';

  @override
  String get commonErrorCodesHospitalClosedThen => 'المستشفى مغلق في ذلك الوقت. اختاروا وقتًا آخر.';

  @override
  String get commonErrorCodesPriceChanged => 'تغيّر السعر. راجعوه قبل الإرسال.';

  @override
  String get commonErrorCodesPriceNotConfigured => 'لم يحدد المستشفى هذا السعر بعد.';

  @override
  String get commonErrorCodesClosureImpactChanged => 'تغيّر عدد الزيارات في ذلك اليوم. راجعوه مرة أخرى.';

  @override
  String get commonErrorCodesBookingIntervalInvalid => 'اختاروا وقتًا في المستقبل لا تتجاوز مدته ساعتين.';

  @override
  String get commonErrorCodesClinicianHospitalRoleRequired => 'لا يمكن لهذا الطبيب استقبال الحجوزات هنا الآن.';

  @override
  String get commonErrorCodesCancellationWindowClosed => 'انتهت مهلة إلغاء هذا الموعد.';

  @override
  String get commonErrorCodesVersionConflict => 'حدث تغيير في هذه الأثناء. تُعرض الآن أحدث نسخة.';

  @override
  String get commonErrorCodesBookingStateInvalid => 'لم يعد من الممكن تغيير هذا الطلب.';

  @override
  String get commonErrorCodesAppointmentStateInvalid => 'لم يعد من الممكن تغيير هذا الموعد.';

  @override
  String get commonErrorCodesBookingOverlap => 'لديكم بالفعل طلب قيد الانتظار في هذا الوقت.';

  @override
  String get commonErrorCodesSlotUnavailable => 'هذا الوقت محجوز بالفعل. يرجى اختيار وقت آخر.';

  @override
  String get commonErrorCodesCheckInWindowClosed => 'يُفتح تسجيل الوصول قبل الزيارة بـ 30 دقيقة ويُغلق عند انتهائها.';

  @override
  String get commonErrorCodesNoShowTooEarly => 'يمكن تسجيل الزيارة الفائتة بعد انتهاء وقتها بـ 30 دقيقة.';

  @override
  String get commonErrorCodesNotSeenTooEarly =>
      'لا يزال من الممكن بدء الاستشارة؛ حاولوا مرة أخرى بعد انتهاء مهلة البدء المتأخر.';

  @override
  String get commonErrorCodesClinicianOffShift =>
      'لا توجد للطبيب مناوبة تغطي هذا الوقت. أضيفوا مناوبة في تبويب المناوبات أولًا، أو ارفضوا الطلب.';

  @override
  String get commonErrorCodesClinicianRoleEnded => 'لم يعد هذا الطبيب يقدم استشارات هنا.';

  @override
  String get commonErrorCodesPatientAccountInactive => 'حساب المريض غير نشط.';

  @override
  String get commonErrorCodesIdempotencyConflict => 'سبق أن اتخذ شخص آخر قرارًا بشأن هذا الطلب.';

  @override
  String get commonErrorCodesIdempotencyKeyInvalid => 'تعذر إرسال الطلب بأمان. يرجى المحاولة مرة أخرى.';

  @override
  String get commonErrorCodesLeaveBalanceExceeded => 'لا تكفي الأيام المتبقية من هذه الإجازة هذه السنة.';

  @override
  String get commonErrorCodesLeaveDatesInvalid =>
      'اختاروا أيامًا ضمن سنة واحدة، بحد أقصى 90 يومًا، على ألا تبدأ قبل أكثر من 30 يومًا مضت.';

  @override
  String get commonErrorCodesLeaveOverlap => 'لديكم بالفعل إجازة مطلوبة أو تمت الموافقة عليها في بعض هذه الأيام.';

  @override
  String get commonErrorCodesLeaveStateInvalid => 'لم يعد من الممكن تغيير طلب الإجازة هذا.';

  @override
  String get commonErrorCodesLeaveNotEmployed => 'الإجازات مخصصة للموظفين في هذه المؤسسة.';

  @override
  String get commonErrorCodesLeaveDeciderInvalid => 'القرار في هذا الطلب لمدير صاحب الطلب أو للموارد البشرية فقط.';

  @override
  String get commonErrorCodesSickNoteInUse => 'تقرير الإجازة المرضية هذا مرفق بالفعل بطلب إجازة آخر.';

  @override
  String get commonErrorCodesSickNoteNotFound => 'لم يُعثر على تقرير الإجازة المرضية هذا ضمن مستنداتكم.';

  @override
  String get commonErrorCodesAttendanceAlreadyIn => 'لقد سجلتم الدخول للعمل اليوم بالفعل.';

  @override
  String get commonErrorCodesAttendanceNotIn => 'سجلوا الدخول للعمل أولًا.';

  @override
  String get commonErrorCodesAttendanceOnLeave => 'أنتم اليوم في إجازة تمت الموافقة عليها.';

  @override
  String get commonErrorCodesAttendanceUseShift => 'لديكم مناوبة اليوم؛ سجلوا الدخول للعمل في المناوبة.';

  @override
  String get commonErrorCodesClockInWindowClosed =>
      'يُفتح تسجيل الدخول للعمل قبل المناوبة بـ 30 دقيقة ويُغلق عند انتهائها.';

  @override
  String get commonErrorCodesAttendanceAlreadyRecorded => 'سبق أن سجّلتم الدخول للعمل في هذه المناوبة.';

  @override
  String get commonErrorCodesAttendanceNotFound => 'سجلوا الدخول للعمل في هذه المناوبة أولًا.';

  @override
  String get commonErrorCodesAttendanceStateInvalid => 'لقد سجلتم الخروج من العمل في هذه المناوبة بالفعل.';

  @override
  String get commonErrorCodesRoomCheckOutRequired => 'سجلوا مغادرة غرفتكم أولًا، ثم سجلوا الخروج من العمل.';

  @override
  String get commonErrorCodesShiftNotFound => 'لم تعد هذه المناوبة في الجدول.';

  @override
  String get commonErrorCodesHospitalInactive => 'هذا المستشفى غير نشط حاليًا.';

  @override
  String get commonErrorCodesStaffRequestStateInvalid => 'لم يعد من الممكن تغيير طلب الموظف هذا.';

  @override
  String get commonErrorCodesStaffRequestSelfDecision => 'القرار في هذا الطلب للموارد البشرية، وليس أبدًا لمن قدّمه.';

  @override
  String get commonErrorCodesStaffRequestNoteRequired => 'اذكروا سبب رفض الطلب.';

  @override
  String get commonErrorCodesStaffRequestDuplicate => 'لديكم بالفعل طلب من هذا النوع قيد الانتظار.';

  @override
  String get commonErrorCodesStaffRequestNotEmployed => 'طلبات الموظفين مخصصة للموظفين في هذه المؤسسة.';

  @override
  String get commonErrorCodesMediaNotFound => 'هذا الملف غير متاح.';

  @override
  String get commonErrorCodesMediaSizeInvalid => 'هذا الملف فارغ أو أكبر من 10 MB.';

  @override
  String get commonErrorCodesMediaTypeInvalid => 'يمكن إضافة ملفات PNG وJPEG وPDF فقط.';

  @override
  String get commonErrorCodesMediaUnavailable => 'لم يتم فحص هذا الملف بعد.';

  @override
  String get commonErrorCodesMediaUnsafe => 'قد يكون هذا الملف ضارًا ولم يتم حفظه.';

  @override
  String get commonErrorCodesChatAttachmentInvalid => 'لا يمكن استخدام هذا المرفق هنا.';

  @override
  String get commonErrorCodesChatNoActiveRecipient => 'لا يمكن لأحد في هذه المحادثة تلقي الرسائل الآن.';

  @override
  String get commonErrorCodesChatNotAtHospital => 'لستم من المنتسبين إلى هذا المستشفى.';

  @override
  String get commonErrorCodesStaffClockInRequired => 'سجّلوا الدخول للعمل في مناوبتكم أولًا.';

  @override
  String get commonErrorCodesCoverageWindowClosed => 'هذه الغرفة ليست مخصصة لكم في هذا الوقت.';

  @override
  String get commonErrorCodesRoomOccupiedByStaff => 'لا يزال طبيب أو ممرض آخر في هذه الغرفة.';

  @override
  String get commonErrorCodesCoverageStateInvalid => 'سبق تسجيل الوصول إلى هذه الغرفة أو المغادرة منها.';

  @override
  String get commonErrorCodesRoomInactive => 'هذه الغرفة غير مستخدمة.';

  @override
  String get commonErrorCodesRoomCoverageRequired => 'سجّلوا الوصول إلى غرفتكم أولًا.';

  @override
  String get commonErrorCodesRoomOccupiedByPatient => 'أنهوا الزيارة المفتوحة بالفعل في هذه الغرفة أولًا.';

  @override
  String get commonErrorCodesSessionStartWindowClosed => 'لا يمكن بدء هذه الزيارة الآن.';

  @override
  String get commonErrorCodesSessionAlreadyExists => 'بدأت هذه الزيارة بالفعل.';

  @override
  String get commonErrorCodesSessionStateInvalid => 'انتهت هذه الزيارة بالفعل.';

  @override
  String get commonErrorCodesSessionHandoverRequired => 'أنهوا الزيارة أو سلّموها قبل مغادرة الغرفة.';

  @override
  String get commonErrorCodesSuccessorRoomCoverageRequired => 'يجب أن يسجل الطبيب الآخر الوصول إلى هذه الغرفة أولًا.';

  @override
  String get commonErrorCodesSuccessorNotFree =>
      'هذا الطبيب غير متاح الآن: في غرفة أو زيارة أخرى، أو ليس في العمل، أو ليس ضمن فريق الرعاية.';

  @override
  String get commonErrorCodesTakeoverAlreadyWaiting => 'تم إرسال طلب إلى طبيب آخر من قبل. اسحبوا ذلك الطلب أولًا.';

  @override
  String get commonErrorCodesTakeoverNotFound => 'لم يعد هذا الطلب قيد الانتظار.';

  @override
  String get commonErrorCodesTakeoverNotNeeded =>
      'انتهى الوقت المخطط في هذه الغرفة. يمكن للطبيب التالي تسجيل الوصول إلى الغرفة واستلام الزيارة.';

  @override
  String get commonErrorCodesTakeoverStateInvalid => 'لم يعد هذا الطلب قيد الانتظار.';

  @override
  String get commonErrorCodesTreatmentTypeInactive => 'لم يعد هذا العلاج يُقدَّم.';

  @override
  String get commonErrorCodesSessionNotCompleted => 'أنهوا الزيارة قبل وصف الأدوية.';

  @override
  String get commonErrorCodesPrescriptionDuplicateMedicine => 'هذا الدواء موجود بالفعل في الوصفة الطبية.';

  @override
  String get commonErrorCodesMedicineNotAuthorizedAtHospital => 'لا يمكن وصف هذا الدواء في هذا المستشفى.';

  @override
  String get commonErrorCodesPrescriptionStateInvalid => 'لم يعد من الممكن تغيير هذه الوصفة الطبية.';

  @override
  String get commonErrorCodesLicenceRequired =>
      'الأدوية شبه المراقبة تتطلب ترخيصًا ساريًا يسمح بها. اسألوا الموارد البشرية.';

  @override
  String get commonErrorCodesMedicineControlled => 'هذا ممكن فقط على نموذج وزارة الصحة الخاص.';

  @override
  String get commonErrorCodesPickupAlreadyAttended => 'تتم خدمة هذا المريض في إحدى الصيدليات الآن.';

  @override
  String get commonErrorCodesPrescriptionAllergy =>
      'لم يتم الحفظ: يوجد دواء يطابق حساسية. اكتبوا لماذا لا يزال ضروريًا، أو غيّروه.';

  @override
  String get commonErrorCodesAllergyExists => 'هذه الحساسية مسجلة بالفعل.';

  @override
  String get commonErrorCodesAllergyActive => 'لدى هذا المريض حساسية نشطة. تُعرض الآن أحدث قائمة.';

  @override
  String get commonErrorCodesAllergyClosed => 'تم إغلاق هذه الحساسية من قبل.';

  @override
  String get commonErrorCodesAllergyLimitReached => 'لدى هذا المريض 100 حساسية مسجلة بالفعل.';

  @override
  String get commonErrorCodesAllergyNotFound => 'لم يُعثر على هذه الحساسية.';

  @override
  String get commonErrorCodesAllergyInvalid => 'اختاروا مادة فعالة واحدة أو مجموعة واحدة، أو اكتبوا اسمًا.';

  @override
  String get commonErrorCodesIngredientNotFound => 'لم يعد هذا في قائمة المستشفى. اختاروا غيره.';

  @override
  String get commonErrorCodesTestOrderDuplicate => 'هذا الفحص مطلوب بالفعل لهذه الزيارة ولم يتم إجراؤه بعد.';

  @override
  String get commonErrorCodesTestOrderNotFound => 'لم يتم العثور على هذا الفحص.';

  @override
  String get commonErrorCodesTestOrderStateInvalid => 'تغير هذا الفحص في هذه الأثناء. تُعرض الآن أحدث نسخة.';

  @override
  String get commonErrorCodesTestResultReviewed => 'سبق أن راجع طبيب آخر هذه النتيجة.';

  @override
  String get commonErrorCodesTestTypeInactive => 'أحد الفحوص المختارة لم يعد متوفرًا. أزيلوه أو اختاروا غيره.';

  @override
  String get commonErrorCodesTestTypeNotFound => 'هذا الفحص لم يعد في القائمة.';

  @override
  String get commonErrorCodesShiftOverlap => 'لدى هذا الشخص بالفعل مناوبة تتداخل مع هذا الوقت.';

  @override
  String get commonErrorCodesShiftIntervalInvalid => 'يجب أن تبدأ المناوبة في المستقبل وألا تتجاوز مدتها 24 ساعة.';

  @override
  String get commonErrorCodesShiftStarted => 'بدأت هذه المناوبة بالفعل، لذلك تبقى في السجل.';

  @override
  String get commonErrorCodesShiftInUse => 'توجد زيارات أو تغطية غرف محجوزة في هذه المناوبة. انقلوها أو ألغوها أولًا.';

  @override
  String get commonErrorCodesClinicianNotFound => 'هذا الشخص ليس طبيبًا أو ممرضًا نشطًا.';

  @override
  String get commonErrorCodesSignInAgain => 'سجلوا الدخول مرة أخرى لحفظ بياناتكم.';

  @override
  String get commonErrorCodesPrivacyRequestAlreadyWaiting =>
      'لديكم بالفعل طلب من هذا النوع. يمكنكم إرسال طلب آخر بعد الرد.';

  @override
  String get commonErrorCodesPrivacyRequestStateInvalid => 'تم الرد على هذا الطلب أو سحبه من قبل.';

  @override
  String get commonErrorCodesSignUpRequired =>
      'لا يوجد حساب CareTrack مرتبط بتسجيل الدخول هذا بعد. أكملوا إنشاء الحساب لاستخدام التطبيق.';

  @override
  String get commonErrorCodesSignUpAlreadyDone => 'يوجد بالفعل حساب CareTrack مرتبط ببيانات الدخول هذه.';

  @override
  String get commonErrorCodesInvitationEmailUnverified =>
      'أكدوا بريدكم الإلكتروني من صندوق الوارد، ثم سجّلوا الدخول مرة أخرى.';

  @override
  String get commonErrorCodesResidenceCityInvalid => 'اختاروا مدينة في البلد الذي تقيمون فيه.';

  @override
  String get commonErrorCodesHospitalNotFound => 'لم يعد هذا المستشفى متاحًا. يرجى اختيار مستشفى آخر.';

  @override
  String get documentNavDocuments => 'المستندات';

  @override
  String get documentNavVisits => 'الزيارات';

  @override
  String get documentMyDocumentsTitle => 'المستندات';

  @override
  String get documentMyDocumentsSubtitle => 'التقارير والشهادات والخطابات التي أصدرها فريق الرعاية الخاص بكم.';

  @override
  String get documentMyDocumentsEmpty => 'لا توجد مستندات بعد.';

  @override
  String get documentMyDocumentsEmptyHint => 'تظهر هنا المستندات التي يصدرها طبيبكم أو ممرضكم بعد الزيارة.';

  @override
  String documentIssuedBy(Object name) {
    return 'صادر عن $name';
  }

  @override
  String get documentVisitsTitle => 'زياراتي';

  @override
  String get documentVisitsSubtitle => 'زياراتكم هنا والمستندات المكتوبة لها. اكتبوا المستندات على الويب.';

  @override
  String get documentVisitsEmpty => 'لا توجد زيارات بعد.';

  @override
  String get documentVisitsEmptyHint => 'تظهر هنا الزيارات المحجوزة لديكم في هذا المستشفى.';

  @override
  String get documentVisitDocuments => 'مستندات هذه الزيارة';

  @override
  String get documentNoDocuments => 'لا توجد مستندات لهذه الزيارة بعد.';

  @override
  String get documentNotArrived => 'يمكن كتابة المستندات بعد وصول المريض.';

  @override
  String documentRestLine(Object from, Object to) {
    return 'راحة من $from إلى $to';
  }

  @override
  String get documentUseForLeave => 'استخدام لإجازتي';

  @override
  String get documentUseForLeaveHint =>
      'اطلبوا إجازة مرضية من جهة عملكم مع إرفاق هذا التقرير. ترى جهة العمل من أصدره والأيام، ولا ترى محتواه أبدًا.';

  @override
  String get documentKindsSickLeave => 'إجازة مرضية';

  @override
  String get documentKindsMedicalReport => 'تقرير طبي';

  @override
  String get documentKindsAttendanceCertificate => 'شهادة حضور';

  @override
  String get documentKindsFitnessCertificate => 'شهادة لياقة صحية';

  @override
  String get documentKindsReferralNote => 'رسالة إحالة';

  @override
  String get documentKindsGeneralLetter => 'خطاب';

  @override
  String get familyTitle => 'عائلتي';

  @override
  String get familySubtitle => 'تابعوا رعاية أطفالكم، وحددوا من يمكن للمستشفى الاتصال به.';

  @override
  String familyForPerson(Object name) {
    return 'لـ: $name';
  }

  @override
  String get familyMe => 'أنا';

  @override
  String get familyWhoTitle => 'لمن هذه الصفحات؟';

  @override
  String familyActingFor(Object name, Object age) {
    return 'أنتم تتابعون رعاية $name، $age';
  }

  @override
  String get familyBackToMe => 'الرجوع إلى صفحاتي';

  @override
  String familyCareOf(Object name) {
    return 'رعاية $name';
  }

  @override
  String get familyChildrenTitle => 'الأطفال';

  @override
  String get familyAdd => 'إضافة طفل';

  @override
  String get familyAddHospital => 'إضافة مستشفى';

  @override
  String get familyOpen => 'فتح';

  @override
  String get familyOpenNow => 'مفتوح الآن';

  @override
  String get familyStop => 'إنهاء متابعة الرعاية';

  @override
  String get familyWithdraw => 'سحب';

  @override
  String get familyStopTitle => 'هل تريدون إنهاء متابعة رعاية هذا الطفل؟';

  @override
  String familyStopMessage(Object name, Object hospital) {
    return 'لن تروا بعد الآن رعاية $name في $hospital. للعودة، يجب أن يتحقق المستشفى من أوراقكم مرة أخرى.';
  }

  @override
  String get familyWithdrawTitle => 'سحب هذا الطلب؟';

  @override
  String familyWithdrawMessage(Object name) {
    return 'لن يتحقق المستشفى بعد الآن من طلبكم بشأن $name.';
  }

  @override
  String get familyStopped => 'تم. يمكنكم إضافة الطفل من جديد في أي وقت.';

  @override
  String get familyEmptyTitle => 'لا يوجد أطفال بعد';

  @override
  String get familyEmptyHint => 'أضيفوا طفلًا لحجز مواعيده ومتابعة رعايته.';

  @override
  String familyWaiting(Object hospital) {
    return 'أحضروا بطاقة هويتكم وشهادة الميلاد أو وثيقة المحكمة إلى استقبال $hospital.';
  }

  @override
  String familyAskHospital(Object hospital) {
    return 'اسألوا $hospital إذا كانت لديكم أسئلة.';
  }

  @override
  String familyUntil(Object day) {
    return 'يمكنكم متابعة رعاية هذا الطفل حتى $day.';
  }

  @override
  String get familyAccessEnded => 'لم يعد بإمكانكم التصرف نيابة عن هذا الطفل. هذه صفحاتكم الخاصة.';

  @override
  String get familyNoHospitalHint => 'أضيفوا مستشفى لهذا الطفل في \"عائلتي\".';

  @override
  String get familyAddLead => 'يتحقق المستشفى من بطاقة هويتكم ومن شهادة الميلاد أو وثيقة المحكمة قبل أن تروا أي شيء.';

  @override
  String familyHospitalTitle(Object name) {
    return 'إضافة مستشفى من أجل $name';
  }

  @override
  String get familyChildName => 'الاسم الكامل للطفل';

  @override
  String get familyChildNameHint => 'كما في شهادة الميلاد';

  @override
  String get familyBirthDate => 'تاريخ الميلاد';

  @override
  String get familyGender => 'الجنس';

  @override
  String get familyRelationship => 'صفتكم';

  @override
  String get familyHospital => 'المستشفى';

  @override
  String get familyHospitalPlaceholder => 'اكتبوا للبحث عن مستشفى';

  @override
  String get familySend => 'إرسال الطلب';

  @override
  String familySent(Object hospital) {
    return 'تم الإرسال. أحضروا أوراقكم إلى استقبال $hospital.';
  }

  @override
  String get familyKinTitle => 'أقرب الأقارب';

  @override
  String get familyKinLeadMe => 'بمن يتصل المستشفى بشأنكم؟';

  @override
  String familyKinLeadChild(Object name) {
    return 'بمن يتصل المستشفى بشأن $name؟';
  }

  @override
  String get familyKinName => 'الاسم';

  @override
  String get familyKinRelationship => 'صلة القرابة';

  @override
  String get familyKinRelationshipHint => 'مثال: أخ أو صديق';

  @override
  String get familyKinPhone => 'رقم الهاتف المحمول';

  @override
  String get familyKinPhoneHint => 'مع رمز البلد، مثال: +97333123456';

  @override
  String get familyKinPhoneInvalid => 'ابدؤوا بعلامة + ورمز البلد، أرقام فقط.';

  @override
  String get familySave => 'حفظ';

  @override
  String get familySaved => 'تم الحفظ.';

  @override
  String get familyBirthTitle => 'ما تاريخ ميلادكم؟';

  @override
  String get familyBirthLead =>
      'نحتاج إلى تاريخ ميلادكم قبل أن تستخدموا CareTrack لرعايتكم الخاصة. يمكن إدخاله مرة واحدة؛ وبعد ذلك لا يمكن لغير مستشفاكم تصحيحه.';

  @override
  String get familyBirthChoose => 'اختاروا تاريخ ميلادكم';

  @override
  String get familyBirthSave => 'حفظ ومتابعة';

  @override
  String get familyBirthConfirmTitle => 'هل هذا تاريخ ميلادكم؟';

  @override
  String familyBirthConfirmMessage(Object day) {
    return 'أدخلتم $day. لا يمكنكم تغييره بأنفسكم بعد ذلك.';
  }

  @override
  String get familyBirthConfirm => 'نعم، حفظ';

  @override
  String get familyBirthChange => 'لا، تغيير';

  @override
  String get familyUnderAgeTitle => 'يتابع أحد والديكم أو ولي أمركم رعايتكم هنا';

  @override
  String familyUnderAgeLead(Object age) {
    return 'CareTrack مخصص للأشخاص من عمر $age سنة. يمكن لأحد والديكم أو ولي أمركم إضافتكم في حسابه وإحضار أوراقه إلى استقبال المستشفى.\n\nهل تاريخ ميلادكم خاطئ؟ اطلبوا من استقبال مستشفاكم تصحيحه.';
  }

  @override
  String get familyUnderAgeSignUp =>
      'عمركم أصغر من أن يكون لكم حساب خاص، ولم يتم حفظ أي شيء. يمكن لأحد والديكم أو ولي أمركم إضافتكم في حسابه الخاص وإحضار أوراقه إلى استقبال المستشفى.';

  @override
  String filePicture(Object number, Object count) {
    return 'الصورة $number من $count';
  }

  @override
  String get fileLoading => 'جارٍ تحميل الصورة';

  @override
  String get fileBroken => 'لا يمكن عرض هذه الصورة.';

  @override
  String get fileSavePdf => 'حفظ PDF';

  @override
  String get fileSave => 'حفظ';

  @override
  String get fileSaved => 'تم حفظ الملف.';

  @override
  String guardianChild(Object age) {
    return 'طفل، $age';
  }

  @override
  String get guardianContacts => 'بمن يتم الاتصال';

  @override
  String get guardianNoGuardians => 'لا يوجد ولي أمر مؤكد في هذا المستشفى.';

  @override
  String get guardianNextOfKin => 'أقرب الأقارب';

  @override
  String get guardianNoNextOfKin => 'لم يتم تحديد أقرب الأقارب.';

  @override
  String get guardianNoPhone => 'لا يوجد رقم هاتف';

  @override
  String get guardianHide => 'إخفاء عن أولياء الأمور';

  @override
  String get guardianHideTitle => 'هل تريدون إخفاء هذه الزيارة عن أولياء الأمور؟';

  @override
  String get guardianHideMessage =>
      'يبقى ظاهرًا لهم أنه كان هناك موعد، لكنهم لا يرون ملخصه أو نتائجه أو وصفاته الطبية أو مستنداته، ولا تصلهم أخبار عنه. تبقى الحساسية ظاهرة دائمًا، من أجل سلامة الطفل. لا يرى السبب إلا فريق الرعاية.';

  @override
  String get guardianHideReason => 'السبب، لفريق الرعاية فقط';

  @override
  String guardianHidden(Object reason) {
    return 'مخفي عن أولياء الأمور: $reason';
  }

  @override
  String get guardianHiddenDone => 'لم يعد أولياء الأمور يرون ما كُتب في هذه الزيارة.';

  @override
  String get guardianShow => 'إظهار لأولياء الأمور';

  @override
  String get guardianShowTitle => 'هل تريدون إظهار هذه الزيارة لأولياء الأمور؟';

  @override
  String get guardianShowMessage => 'سيرون الزيارة وكل ما يتعلق بها.';

  @override
  String get guardianShown => 'يرى أولياء الأمور هذه الزيارة من جديد.';

  @override
  String get guardianWebsiteOnly => 'افتحوا موقع CareTrack للتحقق من هذا الطلب.';

  @override
  String get historySection => 'التاريخ المرضي';

  @override
  String get historyOpen => 'فتح التاريخ المرضي';

  @override
  String get historyEmpty => 'لم يتم تسجيل أي تاريخ مرضي بعد';

  @override
  String get historyAdd => 'إضافة إلى التاريخ المرضي';

  @override
  String get historyAdded => 'تمت الإضافة إلى التاريخ المرضي.';

  @override
  String get historyKind => 'التاريخ المرضي لمن؟';

  @override
  String get historyCondition => 'الحالة المرضية';

  @override
  String get historyDescription => 'التفاصيل (اختياري)';

  @override
  String get historyStatus => 'الحالة';

  @override
  String get historyOnset => 'منذ (اختياري)';

  @override
  String get historyNoOnset => 'غير معروف';

  @override
  String get historyRelative => 'القريب';

  @override
  String historySince(Object day) {
    return 'منذ $day';
  }

  @override
  String historyRecorded(Object day) {
    return 'تاريخ التسجيل: $day';
  }

  @override
  String historyReported(Object day) {
    return 'تم الإبلاغ: $day';
  }

  @override
  String get historyKindsMedical => 'المريض';

  @override
  String get historyKindsFamily => 'عائلي';

  @override
  String get historyHeadingsMedical => 'التاريخ المرضي';

  @override
  String get historyHeadingsFamily => 'التاريخ العائلي';

  @override
  String get historyRelativesParent => 'أحد الوالدين';

  @override
  String get historyRelativesSibling => 'أخ أو أخت';

  @override
  String get historyRelativesChild => 'ابن أو ابنة';

  @override
  String get historyRelativesGrandparent => 'جد أو جدة';

  @override
  String get historyRelativesOther => 'قريب آخر';

  @override
  String get homeGreeting => 'مرحبًا';

  @override
  String homeGreeting2(Object name) {
    return 'مرحبًا، $name';
  }

  @override
  String get homeSubtitle => 'إليكم الوضع اليوم.';

  @override
  String get homeOpenRequests => 'قيد الانتظار';

  @override
  String get homeUpcoming => 'القادمة';

  @override
  String get homeCompleted => 'الزيارات المكتملة';

  @override
  String get homeNextVisit => 'الزيارة القادمة';

  @override
  String get homeNoNextVisit => 'لا توجد زيارة محجوزة';

  @override
  String get homeNoNextVisitHint => 'اطلبوا موعدًا مع طبيب وسيظهر هنا بعد تأكيده.';

  @override
  String get homeJourney => 'مسار الزيارة';

  @override
  String get hospitalNearTitle => 'مستشفيات قريبة منكم';

  @override
  String get hospitalNearSubtitle =>
      'المستشفيات والعيادات في مدينتكم أولًا، ثم التي تخدمها. اعرفوا المفتوح منها الآن قبل أن تذهبوا.';

  @override
  String get hospitalFilterLabel => 'حالة الفتح';

  @override
  String get hospitalAll => 'الكل';

  @override
  String hospitalClosesAt(Object time) {
    return 'يغلق الساعة $time';
  }

  @override
  String hospitalOpensAt(Object when) {
    return 'يفتح $when';
  }

  @override
  String get hospitalToday => 'اليوم';

  @override
  String get hospitalEmptyTitle => 'لا يوجد مستشفى مطابق';

  @override
  String get hospitalEmptyHint => 'جربوا تصفية أخرى، أو اطلبوا من مستشفاكم تسجيل مكان سكنكم.';

  @override
  String get hospitalFindTitle => 'البحث عن مستشفى';

  @override
  String get hospitalFindSubtitle =>
      'اختاروا بلدًا ومدينة لرؤية المستشفيات والعيادات فيها، وهل هي مفتوحة الآن، وهل الزيارة مجانية.';

  @override
  String get hospitalCountry => 'البلد';

  @override
  String get hospitalAnyCountry => 'أي بلد';

  @override
  String get hospitalCity => 'المدينة';

  @override
  String get hospitalAnyCity => 'أي مدينة في هذا البلد';

  @override
  String get hospitalTypeLabel => 'حكومي أو خاص';

  @override
  String get hospitalPublicAndPrivate => 'حكومي وخاص';

  @override
  String get hospitalFindEmpty => 'لا يوجد مستشفى يطابق هذه التصفية.';

  @override
  String get hospitalFindEmptyHint => 'جربوا مدينة أخرى أو أوقفوا أحد خيارات التصفية.';

  @override
  String get hospitalSignInToBook => 'تسجيل الدخول لحجز زيارة';

  @override
  String get leaveNav => 'الإجازات';

  @override
  String get leaveNavRequests => 'طلبات الإجازة';

  @override
  String get leaveTitle => 'إجازاتي';

  @override
  String get leaveSubtitle => 'إجازاتكم هذه السنة، وطلب المزيد. القرار لمديركم أو للموارد البشرية.';

  @override
  String get leaveNotEmployed => 'الإجازات مخصصة للموظفين في هذه المؤسسة.';

  @override
  String get leaveNoTypes => 'لا توجد أنواع إجازات في مؤسستكم بعد. تضيفها الموارد البشرية.';

  @override
  String leaveAllowed(Object days) {
    return 'الأيام في السنة: $days';
  }

  @override
  String get leaveNoLimit => 'بلا حد';

  @override
  String leaveTaken(Object days) {
    return 'المستخدم: $days';
  }

  @override
  String leaveWaiting(Object days) {
    return 'قيد الانتظار: $days';
  }

  @override
  String leaveLeft(Object days) {
    return 'المتبقي: $days';
  }

  @override
  String get leavePaid => 'مدفوعة الأجر';

  @override
  String get leaveUnpaid => 'غير مدفوعة الأجر';

  @override
  String get leaveAskTitle => 'طلب إجازة';

  @override
  String get leaveType => 'نوع الإجازة';

  @override
  String get leaveStart => 'اليوم الأول';

  @override
  String get leaveEnd => 'اليوم الأخير';

  @override
  String get leaveReason => 'السبب (اختياري)';

  @override
  String get leaveChooseDay => 'اختاروا يومًا';

  @override
  String leaveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 أيام',
    );
    return '$_temp0';
  }

  @override
  String get leaveTooLong => '90 يومًا كحد أقصى في المرة الواحدة.';

  @override
  String get leaveOneYear => 'اجعلوا اليوم الأول واليوم الأخير في السنة نفسها.';

  @override
  String leaveNotEnough(Object left) {
    return 'الأيام المتبقية من هذه الإجازة هذه السنة: $left فقط.';
  }

  @override
  String get leaveAsk => 'طلب إجازة';

  @override
  String get leaveAsked => 'تم إرسال طلبكم إلى مديركم.';

  @override
  String leaveSickNoteAttached(Object hospital, Object doctor) {
    return 'تقرير إجازة مرضية من $hospital، بواسطة $doctor';
  }

  @override
  String get leaveSickNoteHint => 'ترى جهة عملكم من أصدره وعدد الأيام، ولا ترى محتواه أبدًا.';

  @override
  String get leaveRemoveSickNote => 'إزالة';

  @override
  String get leaveMineTitle => 'طلباتي';

  @override
  String get leaveNoRequests => 'لم تُطلب أي إجازة هذه السنة.';

  @override
  String get leaveToDecideTitle => 'بانتظار القرار';

  @override
  String get leaveToDecideLead => 'طلبات الأشخاص التابعين لكم إداريًا.';

  @override
  String get leaveApprove => 'موافقة';

  @override
  String get leaveReject => 'رفض';

  @override
  String get leaveCancel => 'إلغاء';

  @override
  String leaveApproved(Object name) {
    return 'تمت الموافقة على إجازة $name.';
  }

  @override
  String leaveRejected(Object name) {
    return 'تم رفض إجازة $name.';
  }

  @override
  String get leaveCancelled => 'تم إلغاء الإجازة.';

  @override
  String get leaveRejectTitle => 'رفض هذه الإجازة؟';

  @override
  String leaveRejectMessage(Object name, Object days) {
    return 'طلب إجازة من $name: $days. اذكروا سبب الرفض.';
  }

  @override
  String get leaveRejectReason => 'السبب';

  @override
  String get leaveCancelTitle => 'إلغاء هذه الإجازة؟';

  @override
  String leaveCancelMessage(Object days) {
    return 'يُعاد إلى الرصيد: $days.';
  }

  @override
  String leaveDecidedBy(Object name) {
    return 'بواسطة $name';
  }

  @override
  String leaveSickNote(Object hospital, Object doctor) {
    return 'تقرير إجازة مرضية: $hospital · $doctor';
  }

  @override
  String get leaveRequestsTitle => 'طلبات الإجازة';

  @override
  String get leaveRequestsSubtitle => 'إجازات جميع العاملين في المؤسسة. وافقوا على الطلبات قيد الانتظار أو ارفضوها.';

  @override
  String get leaveStatus => 'الحالة';

  @override
  String get leaveAll => 'الكل';

  @override
  String get leaveRequestsEmpty => 'لا توجد طلبات إجازة هنا';

  @override
  String get leaveRequestsEmptyHint => 'جرّبوا حالة أخرى.';

  @override
  String get licenceTitle => 'الترخيص المهني';

  @override
  String get licenceNone => 'لم يُدخل أي ترخيص بعد.';

  @override
  String get licenceNumber => 'رقم الترخيص';

  @override
  String get licenceIssuedOn => 'تاريخ الإصدار';

  @override
  String get licenceExpiresOn => 'اليوم الأخير';

  @override
  String get licenceMayPrescribe => 'يُسمح بوصف الأدوية شبه المراقبة';

  @override
  String get licenceMayNotPrescribe => 'لا يُسمح بوصف الأدوية شبه المراقبة';

  @override
  String get licenceAskHr => 'تتولى الموارد البشرية إدخاله وتجديده.';

  @override
  String get licenceWebsiteOnly => 'افتحوا موقع CareTrack للاطلاع على التراخيص.';

  @override
  String get myVisitTitle => 'الزيارة';

  @override
  String get myVisitOpen => 'عرض هذه الزيارة';

  @override
  String get myVisitInProgress => 'هذه الزيارة جارية. يظهر الملخص هنا عند انتهائها.';

  @override
  String get myVisitNotStarted => 'لم تبدأ هذه الزيارة بعد.';

  @override
  String get myVisitDoctor => 'الطبيب';

  @override
  String get myVisitHospital => 'المستشفى';

  @override
  String get myVisitRoom => 'الغرفة';

  @override
  String get myVisitTime => 'الوقت';

  @override
  String get myVisitSummary => 'ملخص الطبيب';

  @override
  String get myVisitTreatments => 'العلاجات';

  @override
  String get myVisitNoTreatments => 'لم يتم تسجيل أي علاجات';

  @override
  String get myVisitOpenDocuments => 'فتح المستندات';

  @override
  String get notificationTitle => 'الإشعارات';

  @override
  String get notificationEmpty => 'لا جديد';

  @override
  String get notificationEmptyHint => 'تظهر هنا المستجدات عن حجوزاتكم وزياراتكم وطلباتكم.';

  @override
  String get notificationMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notificationOpenInbox => 'فتح الإشعارات';

  @override
  String get notificationUnread => 'غير مقروء';

  @override
  String get notificationStillSending => 'لا يزال هناك شيء قيد الحفظ. افتحوا هذا من إشعاراتكم عند اكتماله.';

  @override
  String get notificationPreferencesTitle => 'الإشعارات';

  @override
  String get notificationPreferencesHint => 'اختاروا كيف يصلكم كل نوع من الأخبار. يحتفظ صندوق الوارد دائمًا بنسخة.';

  @override
  String get notificationPreferencesProviderNote =>
      'داخل التطبيق يعمل الآن. وتعمل الإشعارات الفورية لتذكيرات الزيارات، ويعرضها تطبيق الهاتف كتنبيهات من الهاتف. أما خيارات الإشعارات الفورية الأخرى والبريد الإلكتروني فتُحفظ إلى حين ربطها.';

  @override
  String get notificationInApp => 'في التطبيق';

  @override
  String get notificationPush => 'إشعار فوري';

  @override
  String get notificationEmail => 'البريد الإلكتروني';

  @override
  String get notificationQuietHoursOn => 'استخدام ساعات الهدوء';

  @override
  String get notificationQuietHoursHint =>
      'خلال ساعات الهدوء لا يظهر أي تنبيه، لكن الأخبار تستمر في الوصول إلى صندوق الوارد. الأوقات حسب ساعة المستشفى.';

  @override
  String get notificationQuietStart => 'من';

  @override
  String get notificationQuietEnd => 'إلى';

  @override
  String get notificationPreferencesSave => 'حفظ إعدادات الإشعارات';

  @override
  String get notificationPreferencesSaved => 'تم حفظ إعدادات الإشعارات.';

  @override
  String get notificationTypeLabelsBookingConfirmed => 'تم تأكيد الحجز';

  @override
  String get notificationTypeLabelsBookingRejected => 'تم رفض الحجز';

  @override
  String get notificationTypeLabelsAppointmentCancelled => 'تم إلغاء الموعد';

  @override
  String get notificationTypeLabelsVisitCancelled => 'زيارة ألغاها المستشفى';

  @override
  String get notificationTypeLabelsVisitCancelledAsAsked => 'إلغاء الزيارة بناءً على طلبكم';

  @override
  String get notificationTypeLabelsPrescriptionReady => 'وصفة طبية جديدة';

  @override
  String get notificationTypeLabelsPrescriptionCancelled => 'تم إلغاء الوصفة الطبية';

  @override
  String get notificationTypeLabelsPaymentRecorded => 'تم تسجيل الدفع';

  @override
  String get notificationTypeLabelsRefundRecorded => 'تم تسجيل استرداد المبلغ';

  @override
  String get notificationTypeLabelsLeaveApproved => 'تمت الموافقة على الإجازة';

  @override
  String get notificationTypeLabelsLeaveRejected => 'تم رفض الإجازة';

  @override
  String get notificationTypeLabelsStaffRequestApproved => 'تمت الموافقة على طلب الموارد البشرية';

  @override
  String get notificationTypeLabelsStaffRequestRejected => 'تم رفض طلب الموارد البشرية';

  @override
  String get notificationTypeLabelsPayslipApproved => 'تم اعتماد قسيمة الراتب';

  @override
  String get notificationTypeLabelsChatMessage => 'رسالة جديدة';

  @override
  String get notificationTypeLabelsTestResultSent => 'نتيجة فحص للمراجعة';

  @override
  String get notificationTypeLabelsTestResultUrgent => 'نتيجة فحص عاجلة';

  @override
  String get notificationTypeLabelsTestStopped => 'تعذر إجراء الفحص';

  @override
  String get notificationTypeLabelsTestResultReviewed => 'نتيجتكم جاهزة';

  @override
  String get notificationTypeLabelsTakeoverAsked => 'طلب استلام زيارة';

  @override
  String get notificationTypeLabelsTakeoverAccepted => 'تم استلام الزيارة';

  @override
  String get notificationTypeLabelsTakeoverDeclined => 'تم رفض استلام الزيارة';

  @override
  String get notificationTypeLabelsPrivacyRequestReceived => 'طلب خصوصية جديد';

  @override
  String get notificationTypeLabelsPrivacyRequestDue => 'اقترب موعد الرد على طلب خصوصية';

  @override
  String get notificationTypeLabelsPrivacyRequestAnswered => 'تم الرد على طلب الخصوصية';

  @override
  String get notificationTypeLabelsGuardianshipAsked => 'طلب جديد بشأن طفل';

  @override
  String get notificationTypeLabelsGuardianshipDecided => 'تم الرد على طلب بشأن طفل';

  @override
  String get notificationTypeLabelsGuardianshipEnded => 'انتهى الوصول إلى رعاية طفل';

  @override
  String get notificationTypeLabelsChildGrowsUp => 'طفل يكبر';

  @override
  String get notificationTypeLabelsLicenceExpiresSoon => 'ينتهي ترخيصكم قريبًا';

  @override
  String get notificationTypeLabelsLicenceExpired => 'انتهى ترخيصكم';

  @override
  String get notificationTypeLabelsStaffLicenceExpiresSoon => 'ينتهي ترخيص أحد الموظفين قريبًا';

  @override
  String get notificationTypeLabelsStaffLicenceExpired => 'انتهى ترخيص أحد الموظفين';

  @override
  String get notificationActionLabelsAppointment => 'عرض الموعد';

  @override
  String get notificationActionLabelsBooking => 'عرض الحجز';

  @override
  String get notificationActionLabelsPrescription => 'عرض الوصفة الطبية';

  @override
  String get notificationActionLabelsTestOrder => 'عرض الفحص';

  @override
  String get notificationActionLabelsTestResult => 'عرض النتيجة';

  @override
  String get notificationActionLabelsVisit => 'فتح الزيارة';

  @override
  String get notificationActionLabelsPayment => 'عرض الإيصال';

  @override
  String get notificationActionLabelsRefund => 'عرض المدفوعات';

  @override
  String get notificationActionLabelsLeaveRequest => 'عرض الإجازة';

  @override
  String get notificationActionLabelsStaffRequest => 'عرض الطلب';

  @override
  String get notificationActionLabelsPayslips => 'عرض قسائم الراتب';

  @override
  String get notificationActionLabelsMyData => 'فتح «بياناتي»';

  @override
  String get notificationActionLabelsMyFamily => 'فتح عائلتي';

  @override
  String get notificationActionLabelsMyLicence => 'عرض الترخيص';

  @override
  String get notificationActionLabelsChatConversation => 'فتح المحادثة';

  @override
  String get payslipNav => 'قسائم الرواتب';

  @override
  String get payslipTitle => 'قسائم راتبي';

  @override
  String get payslipSubtitle => 'راتبكم كل شهر، بعد موافقة الموارد البشرية عليه.';

  @override
  String get payslipEmptyTitle => 'لا توجد قسائم رواتب بعد';

  @override
  String get payslipEmptyHint => 'تظهر هنا بعد موافقة الموارد البشرية على رواتب الشهر.';

  @override
  String get payslipNet => 'صافي الراتب';

  @override
  String get payslipBasic => 'الأساسي';

  @override
  String get payslipAllowances => 'البدلات';

  @override
  String get payslipDeductions => 'الاستقطاعات';

  @override
  String get payslipAdjustments => 'التسويات';

  @override
  String get payslipLines => 'التفاصيل';

  @override
  String payslipDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 أيام',
    );
    return '$_temp0';
  }

  @override
  String payslipUnpaidLeave(Object days) {
    return 'إجازة غير مدفوعة الأجر: $days';
  }

  @override
  String payslipAbsent(Object days) {
    return 'الغياب: $days';
  }

  @override
  String get pickerDone => 'تم';

  @override
  String get pickerCancel => 'إلغاء';

  @override
  String get pickerPreviousMonth => 'الشهر السابق';

  @override
  String get pickerNextMonth => 'الشهر التالي';

  @override
  String get pickerPickerStyle => 'نمط أداة الاختيار';

  @override
  String get pickerPickerStyleHint => 'شكل أدوات اختيار التاريخ والوقت لديكم، على كل جهاز تسجلون الدخول منه.';

  @override
  String get pickerSaved => 'تم حفظ نمط أداة الاختيار.';

  @override
  String get pickerDeviceDefault => 'الإعداد الافتراضي للجهاز';

  @override
  String get pickerDeviceDefaultHint => 'حسب إعداد هذا الهاتف';

  @override
  String get pickerLabel => 'أندرويد';

  @override
  String get pickerLabel2 => 'سلس';

  @override
  String get pickerHint => 'عجلات تمرير';

  @override
  String get pickerHint2 => 'تقويم وساعة بتصميم Material';

  @override
  String get pickerHint3 => 'تقويم CareTrack المتحرك';

  @override
  String get prescriptionTitle => 'الوصفات الطبية';

  @override
  String get prescriptionOne => 'الوصفة الطبية';

  @override
  String get prescriptionVisitNotFinished => 'يمكنكم وصف الأدوية بعد انتهاء الزيارة.';

  @override
  String get prescriptionNothingPrescribed => 'لم يوصف شيء بعد';

  @override
  String get prescriptionPrescribe => 'وصف دواء';

  @override
  String prescriptionMedicineNumber(Object number) {
    return 'الدواء $number';
  }

  @override
  String get prescriptionMedicine => 'الدواء';

  @override
  String get prescriptionChooseMedicine => 'اختاروا دواءً';

  @override
  String get prescriptionAlreadyOnList => 'هذا الدواء موجود بالفعل في الوصفة الطبية.';

  @override
  String get prescriptionDose => 'الجرعة';

  @override
  String get prescriptionRoute => 'طريقة الاستعمال';

  @override
  String get prescriptionFrequency => 'كم مرة';

  @override
  String get prescriptionDays => 'الأيام';

  @override
  String prescriptionDaysRule(Object maxDays) {
    return 'من 1 إلى $maxDays';
  }

  @override
  String get prescriptionAmount => 'الكمية';

  @override
  String get prescriptionAmountRule => 'أكثر من 0، بما لا يزيد على 3 منازل عشرية';

  @override
  String get prescriptionAddMedicine => 'إضافة دواء';

  @override
  String get prescriptionRemoveMedicine => 'إزالة هذا الدواء';

  @override
  String get prescriptionCheckList => 'التحقق من القائمة';

  @override
  String get prescriptionConfirmTitle => 'تحقق وتأكيد';

  @override
  String get prescriptionConfirmHint => 'يصل إشعار إلى المريض عند وصفكم الدواء.';

  @override
  String get prescriptionChange => 'تغيير القائمة';

  @override
  String get prescriptionPrescribed => 'تم حفظ الوصفة الطبية وإشعار المريض.';

  @override
  String get prescriptionPrescribedWithPaper =>
      'تم حفظ الوصفة الطبية وإشعار المريض. اطبعوا الصفحة المطلوب توقيعها من موقع CareTrack.';

  @override
  String get prescriptionPrintOnWebsite => 'اطبعوا الصفحة المطلوب توقيعها من موقع CareTrack.';

  @override
  String get prescriptionSemiControlledNote =>
      'يُصرف لمدة شهر واحد كحد أقصى في كل مرة. يحتاج المريض إلى بطاقة هويته والورقة الموقعة.';

  @override
  String get prescriptionBirthDateNeeded => 'يتطلب الدواء شبه المراقب تاريخ الميلاد. اطلبوا من الاستقبال إضافته.';

  @override
  String get prescriptionControlledRefused => 'صفوا هذا الدواء على نموذج وزارة الصحة الخاص.';

  @override
  String get prescriptionAlreadySaved => 'تم حفظ هذا من قبل. تحققوا من القائمة.';

  @override
  String get prescriptionCancel => 'إلغاء الوصفة الطبية';

  @override
  String get prescriptionCancelTitle => 'إلغاء هذه الوصفة الطبية';

  @override
  String get prescriptionCancelHint => 'يتم إبلاغ المريض بعدم استلامها. لا يمكن التراجع عن ذلك.';

  @override
  String get prescriptionReason => 'السبب';

  @override
  String get prescriptionCancelled => 'تم إلغاء الوصفة الطبية.';

  @override
  String prescriptionCancelReason(Object reason) {
    return 'السبب: $reason';
  }

  @override
  String get prescriptionMySubtitle => 'ما تم وصفه، وطريقة استعماله، وما تبقى للاستلام.';

  @override
  String get prescriptionNoPrescriptions => 'لا توجد وصفات طبية بعد';

  @override
  String get prescriptionOpenMine => 'فتح الوصفات الطبية';

  @override
  String get prescriptionDoctor => 'الطبيب';

  @override
  String get prescriptionHospital => 'المستشفى';

  @override
  String get prescriptionDate => 'التاريخ';

  @override
  String get prescriptionMedicines => 'الأدوية';

  @override
  String prescriptionDuration(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'لمدة $days يوم',
      many: 'لمدة $days يومًا',
      few: 'لمدة $days أيام',
      two: 'لمدة يومين',
      one: 'لمدة يوم واحد',
      zero: 'لمدة 0 أيام',
    );
    return '$_temp0';
  }

  @override
  String prescriptionCollected(Object collected, Object left) {
    return 'تم استلام: $collected · المتبقي: $left';
  }

  @override
  String get prescriptionPatientHintsIssued => 'جاهزة للاستلام من إحدى صيدليات المستشفى. أحضروا هويتكم.';

  @override
  String get prescriptionPatientHintsPartiallyCollected =>
      'تبقى بعض الدواء للاستلام من إحدى صيدليات المستشفى. أحضروا هويتكم.';

  @override
  String get prescriptionPatientHintsCancelled => 'ألغاها طبيبكم. لا تستلموها.';

  @override
  String get prescriptionSemiControlledHint =>
      'استلموه من إحدى صيدليات المستشفى. أحضروا بطاقة هويتكم والورقة الموقّعة من طبيبكم.';

  @override
  String get prescriptionAmount2 => 'لا شيء اليوم';

  @override
  String prescriptionAmount3(Object amount) {
    return 'يمكن استلام $amount الآن';
  }

  @override
  String prescriptionRestOn(Object day) {
    return 'الباقي ابتداءً من $day';
  }

  @override
  String get prescriptionFormsTablet => 'قرص';

  @override
  String get prescriptionFormsCapsule => 'كبسولة';

  @override
  String get prescriptionFormsLiquid => 'سائل';

  @override
  String get prescriptionFormsInjection => 'حقنة';

  @override
  String get prescriptionFormsCream => 'كريم';

  @override
  String get prescriptionFormsInhaler => 'بخاخ استنشاق';

  @override
  String get prescriptionFormsPatch => 'لصقة';

  @override
  String get prescriptionFormsOther => 'أخرى';

  @override
  String get privacyTitle => 'بياناتي';

  @override
  String privacyTitleOf(Object name) {
    return 'بيانات $name';
  }

  @override
  String get privacyProfileTitle => 'الخصوصية';

  @override
  String get privacyProfileBody => 'اطلعوا على كيفية استخدام بياناتكم، أو احفظوا نسخة منها، أو اطلبوا تصحيحًا.';

  @override
  String get privacyNoticeTitle => 'إشعار الخصوصية';

  @override
  String get privacyAnswersFor => 'الجهة المسؤولة عن بياناتكم';

  @override
  String get privacyRead => 'لقد قرأت هذا';

  @override
  String get privacyEnglish => 'الإنجليزية';

  @override
  String get privacyCopyTitle => 'نسخة من بياناتكم';

  @override
  String get privacyCopyBody =>
      'كل ما يحتفظ به أي مستشفى عنكم في CareTrack، مع ملفاتكم، في ملف ZIP واحد. قد يلزم أن تسجلوا الدخول مرة أخرى أولًا، حتى لا يتمكن أي شخص آخر من أخذها من هاتفكم. الملف غير مقفل: احفظوه في مكان لا يمكن لأحد غيركم فتحه.';

  @override
  String get privacyNotPatient => 'لستم من مرضى أي مستشفى هنا، لذلك لا يوجد سجل طبي لنسخه.';

  @override
  String get privacySave => 'حفظ';

  @override
  String get privacySaved => 'تم حفظ نسختكم.';

  @override
  String get privacyOtherAccount => 'كان ذلك حسابًا آخر. سجلوا الدخول مرة أخرى بحسابكم.';

  @override
  String get privacyAskTitle => 'تقديم طلب بشأن بياناتكم';

  @override
  String get privacyOrganization => 'الجهة الموجه إليها الطلب';

  @override
  String get privacyKind => 'ما الذي تحتاجون إليه؟';

  @override
  String get privacyDetails => 'التفاصيل';

  @override
  String get privacyDetailsHint => 'مثال: ما هو الخطأ وما الصواب.';

  @override
  String get privacyStopUseHint =>
      'يجب الاحتفاظ بالسجلات الطبية مدة 10 سنوات على الأقل، لذلك لا يمكن حذفها. يمكن إيقاف الاستخدامات الأخرى.';

  @override
  String get privacySend => 'إرسال الطلب';

  @override
  String get privacySent => 'تم إرسال طلبكم. ستجدون الرد هنا.';

  @override
  String get privacyMineTitle => 'طلباتكم';

  @override
  String get privacyEmpty => 'لا توجد طلبات بعد';

  @override
  String get privacyEmptyHint => 'يظهر هنا ما تطلبونه أعلاه مع الرد عليه.';

  @override
  String privacyAsked(Object organization, Object when) {
    return '$organization · تاريخ الطلب $when';
  }

  @override
  String privacyDue(Object when) {
    return 'آخر موعد للرد $when';
  }

  @override
  String privacyAnsweredBy(Object name) {
    return 'بواسطة $name';
  }

  @override
  String get privacyComplain => 'غير راضين؟ يمكنكم تقديم شكوى إلى هيئة حماية البيانات الشخصية على www.pdp.gov.bh.';

  @override
  String get privacyWithdraw => 'سحب';

  @override
  String get privacyWithdrawTitle => 'سحب هذا الطلب؟';

  @override
  String get privacyWithdrawBody => 'لن يرد عليه أحد. يمكنكم إرسال طلب جديد لاحقًا.';

  @override
  String get privacyWithdrawn => 'تم سحب الطلب.';

  @override
  String get privacyAnswerOnWebsite => 'افتحوا موقع CareTrack للرد على طلبات الخصوصية.';

  @override
  String get privacyKindsCorrection => 'تصحيح بياناتي';

  @override
  String get privacyKindsStopUse => 'إيقاف أحد استخدامات بياناتي';

  @override
  String get privacyKindsProblem => 'الإبلاغ عن مشكلة في الخصوصية';

  @override
  String get profileViewProfile => 'ملفي الشخصي';

  @override
  String get profileTitle => 'ملفي الشخصي';

  @override
  String get profileSubtitle => 'حسابكم في CareTrack، والأماكن المسجلون فيها، وتفضيلاتكم.';

  @override
  String get profileUsername => 'اسم المستخدم';

  @override
  String get profileEmail => 'البريد الإلكتروني';

  @override
  String get profileAccountType => 'نوع الحساب';

  @override
  String get profileHospitalsTitle => 'الأماكن المسجلون فيها';

  @override
  String get profileOrganizationsTitle => 'المؤسسات التي تعملون لديها';

  @override
  String get profileNoPlaces => 'لستم مسجلين في أي مستشفى بعد.';

  @override
  String get profilePreferencesTitle => 'التفضيلات';

  @override
  String get profileTheme => 'المظهر الفاتح أو الداكن';

  @override
  String get profileThemeHint => 'يُحفظ اختياركم على هذا الجهاز.';

  @override
  String get profileSecurityTitle => 'تسجيل الدخول والأمان';

  @override
  String get profileSecurityBody =>
      'غيروا كلمة المرور أو البريد الإلكتروني أو رقم الهاتف في حساب تسجيل الدخول إلى CareTrack.';

  @override
  String get profileCopyLink => 'نسخ رابط حساب تسجيل الدخول';

  @override
  String get profileLinkCopied => 'تم نسخ الرابط. افتحوه في متصفحكم.';

  @override
  String get searchSelectSearch => 'اكتبوا للبحث';

  @override
  String get searchSelectEmpty => 'لا توجد نتائج مطابقة.';

  @override
  String get shiftTitle => 'المناوبات';

  @override
  String get shiftSubtitle => 'من يعمل ومتى. لا يمكن تأكيد الحجز إلا ضمن مناوبة الطبيب.';

  @override
  String get shiftAddTitle => 'إضافة مناوبة';

  @override
  String get shiftClinician => 'الطبيب أو الممرض';

  @override
  String get shiftDate => 'التاريخ';

  @override
  String get shiftStart => 'وقت البدء';

  @override
  String get shiftLength => 'المدة';

  @override
  String shiftHours(Object hours) {
    return '$hours س';
  }

  @override
  String get shiftAdd => 'إضافة مناوبة';

  @override
  String get shiftAdded => 'تمت إضافة المناوبة.';

  @override
  String get shiftNoClinicians => 'لا يوجد أطباء أو ممرضون لديهم دور سريري في هذا المستشفى بعد.';

  @override
  String get shiftEveryone => 'الجميع';

  @override
  String get shiftEmpty => 'لا توجد مناوبات قادمة.';

  @override
  String get shiftEmptyHint => 'أضيفوا مناوبة ليصبح تأكيد طلبات الحجز في ذلك الوقت ممكنًا.';

  @override
  String get shiftOnShift => 'في المناوبة';

  @override
  String get shiftShiftEnded => 'انتهت المناوبة';

  @override
  String shiftStartsIn(Object label) {
    return 'تبدأ بعد $label';
  }

  @override
  String get shiftRemove => 'إزالة';

  @override
  String get shiftRemoveTitle => 'إزالة هذه المناوبة؟';

  @override
  String get shiftRemoveBody => 'لن يمكن بعد ذلك تأكيد الحجوزات في هذا الوقت لهذا الشخص.';

  @override
  String get shiftRemoved => 'تمت إزالة المناوبة.';

  @override
  String get shiftInPast => 'اختاروا وقت بدء في المستقبل.';

  @override
  String get shiftPickClinician => 'اختاروا من يعمل في هذه المناوبة.';

  @override
  String get shiftPreview => 'مناوبة جديدة';

  @override
  String get signUpCreateAccount => 'إنشاء حساب';

  @override
  String get signUpTitle => 'إكمال إنشاء الحساب';

  @override
  String get signUpLead => 'أخبرونا قليلًا عنكم واختاروا المستشفى الذي تزورونه. يمكنكم الحجز فيه فور الانتهاء.';

  @override
  String get signUpSignedInAs => 'تم تسجيل الدخول باسم';

  @override
  String get signUpAboutTitle => 'معلومات عنكم';

  @override
  String get signUpGender => 'الجنس';

  @override
  String get signUpFemale => 'أنثى';

  @override
  String get signUpMale => 'ذكر';

  @override
  String get signUpMaritalStatus => 'الحالة الاجتماعية';

  @override
  String get signUpSingle => 'أعزب / عزباء';

  @override
  String get signUpMarried => 'متزوج / متزوجة';

  @override
  String get signUpDateOfBirth => 'تاريخ الميلاد';

  @override
  String get signUpDateOfBirthHint => 'يمكن إدخاله مرة واحدة فقط';

  @override
  String get signUpPhone => 'رقم الهاتف المحمول';

  @override
  String get signUpPhoneHint => 'اختياري، مع رمز البلد، مثال: +97333123456';

  @override
  String get signUpPhoneInvalid => 'ابدؤوا بعلامة + ورمز البلد، أرقام فقط.';

  @override
  String get signUpHomeTitle => 'مكان سكنكم';

  @override
  String get signUpNationality => 'الجنسية';

  @override
  String get signUpResidenceCountry => 'بلد السكن';

  @override
  String get signUpResidenceCity => 'المدينة';

  @override
  String get signUpAddress => 'العنوان';

  @override
  String get signUpAddressInvalid => 'أدخلوا عنوانكم.';

  @override
  String get signUpHospitalTitle => 'مستشفاكم';

  @override
  String get signUpHospitalLead => 'تظهر أولًا المستشفيات الموجودة في مدينتكم أو التي تخدمها.';

  @override
  String get signUpHospital => 'المستشفى';

  @override
  String get signUpHospitalPlaceholder => 'اكتبوا للبحث عن مستشفى';

  @override
  String get signUpChoose => 'اكتبوا للبحث';

  @override
  String get signUpRequired => 'مطلوب';

  @override
  String get signUpSubmit => 'إكمال إنشاء الحساب';

  @override
  String get signUpMissing => 'املؤوا الحقول المميزة أولًا.';

  @override
  String get signUpDone => 'مرحبًا بكم في CareTrack. حسابكم جاهز.';

  @override
  String get signUpUseAnother => 'استخدام حساب آخر';

  @override
  String get signUpPatientNote => 'كل حساب جديد يبدأ كحساب مريض. يحصل موظفو المستشفى على صلاحياتهم من مسؤول النظام.';

  @override
  String get staffRequestNav => 'الطلبات';

  @override
  String get staffRequestTitle => 'طلباتي';

  @override
  String get staffRequestSubtitle => 'اطلبوا من الموارد البشرية خطابًا أو شهادة أو تصحيحًا أو أي شيء آخر غير الإجازات.';

  @override
  String get staffRequestNewRequest => 'طلب جديد';

  @override
  String get staffRequestType => 'ما الذي تحتاجون إليه؟';

  @override
  String get staffRequestDetails => 'التفاصيل';

  @override
  String get staffRequestDetailsHint => 'مثال: الجهة الموجه إليها الخطاب، أو ما ينبغي تصحيحه.';

  @override
  String get staffRequestSend => 'إرسال إلى الموارد البشرية';

  @override
  String get staffRequestSent => 'تم إرسال طلبكم إلى الموارد البشرية.';

  @override
  String get staffRequestEmpty => 'لا توجد طلبات بعد.';

  @override
  String get staffRequestEmptyHint => 'تظهر هنا طلباتكم إلى الموارد البشرية.';

  @override
  String get staffRequestCancel => 'إلغاء الطلب';

  @override
  String get staffRequestCancelTitle => 'إلغاء هذا الطلب؟';

  @override
  String get staffRequestCancelBody => 'لن يظهر بعد ذلك للموارد البشرية كطلب قيد الانتظار.';

  @override
  String get staffRequestCancelled => 'تم إلغاء الطلب.';

  @override
  String staffRequestRaised(Object when) {
    return 'تاريخ التقديم: $when';
  }

  @override
  String staffRequestDecidedBy(Object name) {
    return 'بواسطة $name';
  }

  @override
  String get staffRequestNavHr => 'طلبات الموظفين';

  @override
  String get staffRequestHrTitle => 'طلبات الموظفين';

  @override
  String get staffRequestHrSubtitle =>
      'ما يطلبه العاملون في مستشفياتكم من الموارد البشرية. وافقوا على الطلبات قيد الانتظار أو ارفضوها.';

  @override
  String get staffRequestHrEmpty => 'لا توجد طلبات موظفين هنا';

  @override
  String get staffRequestHrEmptyHint => 'جرّبوا حالة أخرى.';

  @override
  String get staffRequestAll => 'الكل';

  @override
  String get staffRequestApprove => 'موافقة';

  @override
  String get staffRequestReject => 'رفض';

  @override
  String staffRequestApproved(Object name) {
    return 'تمت الموافقة على طلب $name.';
  }

  @override
  String staffRequestRejected(Object name) {
    return 'تم رفض طلب $name.';
  }

  @override
  String get staffRequestRejectTitle => 'رفض هذا الطلب؟';

  @override
  String staffRequestRejectMessage(Object name, Object type) {
    return 'طلب من $name: $type. اذكروا سبب الرفض.';
  }

  @override
  String get staffRequestRejectReason => 'السبب';

  @override
  String get staffRequestTypesEmploymentLetter => 'خطاب عمل';

  @override
  String get staffRequestTypesSalaryCertificate => 'شهادة راتب';

  @override
  String get staffRequestTypesDataCorrection => 'تصحيح بيانات';

  @override
  String get staffRequestTypesGeneral => 'طلب عام للموارد البشرية';

  @override
  String get staffNavQueue => 'قائمة الانتظار';

  @override
  String get staffNavDesk => 'المكتب';

  @override
  String get staffNavShifts => 'المناوبات';

  @override
  String get staffNavMore => 'المزيد';

  @override
  String get staffQueueTitle => 'قائمة طلبات الحجز';

  @override
  String get staffQueueSubtitle => 'الطلبات التي تنتظر قرارًا، الأقدم أولًا.';

  @override
  String get staffQueueEmpty => 'لا توجد طلبات قيد الانتظار.';

  @override
  String get staffQueueEmptyHint => 'تظهر هنا طلبات الحجز الجديدة من المرضى.';

  @override
  String get staffConfirm => 'تأكيد';

  @override
  String get staffConfirmed => 'تم تأكيد الطلب. أصبح لدى المريض موعد الآن.';

  @override
  String get staffReject => 'رفض';

  @override
  String get staffRejectTitle => 'رفض هذا الطلب؟';

  @override
  String get staffRejectBody => 'يرى المريض السبب الذي تكتبونه ويمكنه حجز وقت آخر.';

  @override
  String get staffRejectReason => 'السبب الموجه إلى المريض';

  @override
  String get staffRejected => 'تم رفض الطلب.';

  @override
  String staffWithClinician(Object clinician) {
    return 'مع $clinician';
  }

  @override
  String get staffDeskTitle => 'مكتب المواعيد';

  @override
  String get staffDeskSubtitle => 'سجّلوا وصول المرضى، وأغلقوا الزيارات التي لم تتم.';

  @override
  String get staffDeskEmpty => 'لا يوجد شيء هنا الآن.';

  @override
  String get staffDeskEmptyHint => 'تظهر المواعيد المؤكدة هنا.';

  @override
  String get staffWaitingToArrive => 'في انتظار الوصول';

  @override
  String get staffCheckedInTab => 'تم تسجيل الوصول';

  @override
  String get staffCheckIn => 'تسجيل الوصول';

  @override
  String get staffCheckInTitle => 'كيف تم التحقق من الهوية؟';

  @override
  String get staffCheckedIn => 'تم تسجيل وصول المريض.';

  @override
  String get staffNoShow => 'لم يحضر';

  @override
  String get staffNoShowTitle => 'تسجيل أن المريض لم يحضر؟';

  @override
  String get staffNoShowBody => 'تُغلق الزيارة كموعد فائت ويرى المريض ملاحظتكم.';

  @override
  String get staffNoShowReason => 'ملاحظة';

  @override
  String get staffNoShowDone => 'تم التسجيل كموعد فائت.';

  @override
  String get staffNotSeen => 'لم تتم المعاينة';

  @override
  String get staffNotSeenTitle => 'إغلاق هذه الزيارة بحالة «لم تتم المعاينة»؟';

  @override
  String get staffNotSeenBody => 'تم تسجيل وصول المريض لكن الاستشارة لم تبدأ.';

  @override
  String get staffNotSeenReason => 'السبب';

  @override
  String get staffNotSeenDone => 'تم إغلاق الزيارة: لم تتم المعاينة.';

  @override
  String get staffVerificationIdCard => 'بطاقة الهوية';

  @override
  String get staffVerificationPassport => 'جواز السفر';

  @override
  String get staffVerificationHospitalRecord => 'سجل المستشفى';

  @override
  String get staffOverviewTitle => 'الموظفون';

  @override
  String get staffNoStaffHospital => 'لا تعملون في أي مستشفى في CareTrack بعد.';

  @override
  String get staffNoStaffHospitalHint => 'اطلبوا من مسؤول النظام منحكم دورًا في مستشفاكم.';

  @override
  String get staffLockedTitle => 'هذه الشاشة غير متاحة لكم هنا.';

  @override
  String get staffLockedHint => 'اختاروا مستشفى آخر، أو اطلبوا صلاحية الوصول من مسؤول النظام.';

  @override
  String takeoverAskedTitle(Object name) {
    return 'طلب استلام هذه الزيارة من $name';
  }

  @override
  String get takeoverAskedHint => 'إذا استلمتم الزيارة، تصبحون مسؤولين عن المريض وتُخصص لكم الغرفة الآن.';

  @override
  String get takeoverAccept => 'استلام الزيارة';

  @override
  String get takeoverDecline => 'لا يمكنني الاستلام';

  @override
  String get takeoverAccepted => 'أنتم الآن مسؤولون عن هذه الزيارة.';

  @override
  String get takeoverDeclined => 'تم الرد: لا يمكنكم استلام الزيارة.';

  @override
  String takeoverWaitingTitle(Object name) {
    return 'في انتظار رد $name';
  }

  @override
  String get takeoverWaitingHint => 'لا يتغير الطبيب المسؤول حتى يقبل الطبيب الآخر.';

  @override
  String get takeoverWithdraw => 'سحب الطلب';

  @override
  String get takeoverWithdrawn => 'تم سحب الطلب.';

  @override
  String get takeoverInRoom => 'في الغرفة';

  @override
  String get takeoverFree => 'في العمل ومتاح: يُسأل أولًا';

  @override
  String get takeoverAsk => 'طلب استلام الزيارة';

  @override
  String takeoverAsked(Object name) {
    return 'تم إرسال طلب استلام الزيارة إلى $name.';
  }

  @override
  String get teamNavTeam => 'الفريق';

  @override
  String get teamTeamTitle => 'فريقي';

  @override
  String get teamTeamSubtitle => 'الأشخاص التابعون لكم إداريًا، والأشخاص التابعون لهم.';

  @override
  String get teamTeamEmpty => 'لا يوجد من يتبعكم إداريًا';

  @override
  String get teamTeamEmptyHint => 'عندما تديرون قسمًا، أو تعيّنكم الموارد البشرية مديرًا لشخص ما، يظهر فريقكم هنا.';

  @override
  String teamReports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرؤوس',
      many: '$count مرؤوسًا',
      few: '$count مرؤوسين',
      two: 'مرؤوسان',
      one: 'مرؤوس واحد',
      zero: '0 مرؤوسين',
    );
    return '$_temp0';
  }

  @override
  String get teamNavDepartment => 'القسم';

  @override
  String get teamDepartmentTitle => 'قسمي';

  @override
  String get teamDepartmentSubtitle => 'زملاؤكم في الأقسام التي تعملون فيها، وفي الأقسام التابعة لها.';

  @override
  String get teamDepartmentEmpty => 'لا يوجد ارتباط بقسم';

  @override
  String get teamDepartmentEmptyHint => 'تربطكم الموارد البشرية بمنصب في قسم، ثم يظهر زملاؤكم هنا.';

  @override
  String teamPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
      zero: '0 أشخاص',
    );
    return '$_temp0';
  }

  @override
  String get teamYou => 'أنتم';

  @override
  String get teamMain => 'أساسي';

  @override
  String get teamNoOne => 'لا يوجد أحد هنا بعد.';

  @override
  String get testTitle => 'الفحوصات';

  @override
  String get testOne => 'الفحص';

  @override
  String get testVisitNotStarted => 'يمكنكم طلب الفحوص بعد بدء الزيارة.';

  @override
  String get testNothingOrdered => 'لم يتم طلب أي فحص بعد';

  @override
  String get testKindsLaboratory => 'مختبر';

  @override
  String get testKindsImaging => 'أشعة';

  @override
  String get testPrioritiesRoutine => 'اعتيادي';

  @override
  String get testPrioritiesUrgent => 'عاجل';

  @override
  String get testOrder => 'طلب الفحوص';

  @override
  String get testPickTest => 'الفحص';

  @override
  String get testAddTest => 'إضافة فحص';

  @override
  String get testAddAnother => 'إضافة فحص آخر';

  @override
  String testRemoveTest(Object number) {
    return 'إزالة الفحص $number';
  }

  @override
  String get testAlreadyOnList => 'هذا الفحص موجود بالفعل في القائمة.';

  @override
  String get testQuestion => 'ما الذي تريدون معرفته؟';

  @override
  String get testQuestionHint => 'يقرؤه المختبر أو قسم الأشعة. مثال: تعب منذ شهر، فقر دم؟';

  @override
  String get testCheckList => 'التحقق من القائمة';

  @override
  String get testConfirmTitle => 'تحققوا قبل الطلب';

  @override
  String get testConfirmHint => 'أخبروا المريض بما عليه فعله قبل كل فحص. يظهر له ذلك أيضًا في صفحة نتائجي.';

  @override
  String get testNoPreparation => 'لا توجد تعليمات تحضير مكتوبة لهذا الفحص.';

  @override
  String get testChange => 'تغيير';

  @override
  String get testOrdered => 'تم طلب الفحوص.';

  @override
  String get testAlreadySaved => 'تم حفظ نسخة سابقة من هذا، أما هذه النسخة فلم تُحفظ. تُعرض الآن أحدث نسخة.';

  @override
  String get testVisitNotReady => 'يمكن طلب الفحوص بعد بدء الزيارة.';

  @override
  String testOrderedBy(Object name, Object time) {
    return 'تم الطلب بواسطة $name · $time';
  }

  @override
  String testQuestionLine(Object question) {
    return 'السؤال: $question';
  }

  @override
  String testPreparationLine(Object preparation) {
    return 'قبل الفحص: $preparation';
  }

  @override
  String testClosedBy(Object reason) {
    return 'السبب: $reason';
  }

  @override
  String testClosedBy2(Object closedBy, Object reason) {
    return 'السبب ($closedBy): $reason';
  }

  @override
  String get testCancel => 'إلغاء الفحص';

  @override
  String testCancelTitle(Object test) {
    return 'هل تريدون إلغاء $test؟';
  }

  @override
  String get testCancelHint => 'لن يتم إجراء الفحص. لا يمكن التراجع عن ذلك؛ ويمكنكم طلبه من جديد.';

  @override
  String get testReason => 'السبب';

  @override
  String get testCancelled => 'تم إلغاء الفحص.';

  @override
  String get testRange => 'المجال';

  @override
  String get testNoRange => 'لا يوجد مجال';

  @override
  String testRangeBetween(Object low, Object high) {
    return '$low إلى $high';
  }

  @override
  String testRangeFrom(Object low) {
    return '$low أو أكثر';
  }

  @override
  String testRangeUpTo(Object high) {
    return '$high أو أقل';
  }

  @override
  String get testFindings => 'المشاهدات';

  @override
  String get testConclusion => 'الخلاصة';

  @override
  String testSentBy(Object name, Object time) {
    return 'تم الإرسال بواسطة $name، $time';
  }

  @override
  String testCorrectedBecause(Object reason) {
    return 'تم التصحيح: $reason';
  }

  @override
  String testReviewedBy(Object name, Object time) {
    return 'تمت المراجعة بواسطة $name، $time';
  }

  @override
  String get testNoteForPatient => 'ملاحظة للمريض';

  @override
  String get testDoctorsNote => 'ملاحظة الطبيب';

  @override
  String get testNoteHint => 'معنى النتيجة والخطوة التالية. يقرأها المريض مع النتيجة.';

  @override
  String get testUrgentResult => 'نتيجة عاجلة';

  @override
  String get testShowEarlier => 'إظهار النسخ السابقة';

  @override
  String get testHideEarlier => 'إخفاء النسخ السابقة';

  @override
  String get testEarlierNote => 'نسخة سابقة. حل محلها تصحيح.';

  @override
  String get testReview => 'مراجعة النتيجة';

  @override
  String get testCorrectedMeanwhile => 'تم تصحيح هذه النتيجة في هذه الأثناء. اقرؤوا النتيجة الجديدة قبل مراجعتها.';

  @override
  String get testNoteOutdated => 'تم تصحيح هذه النتيجة بعد أن بدأتم كتابة الملاحظة. اقرؤوها مرة أخرى.';

  @override
  String get testReadAgain => 'لقد قرأتها';

  @override
  String get testReviewDone => 'تأكيد المراجعة';

  @override
  String get testReviewed => 'تمت المراجعة. يمكن للمريض الآن قراءة النتيجة.';

  @override
  String get testNothingToReviewHere => 'لم تعد هذه النتيجة بحاجة إلى مراجعة.';

  @override
  String get testNavResults => 'النتائج';

  @override
  String get testToReviewTitle => 'نتائج للمراجعة';

  @override
  String get testToReviewSubtitle => 'نتائج مرضاكم التي لم يراجعها أي طبيب بعد، العاجلة أولًا.';

  @override
  String get testNoResultsWaiting => 'لا توجد نتائج قيد الانتظار';

  @override
  String get testNoResultsWaitingHint => 'يصلكم إشعار عند وصول نتيجة.';

  @override
  String testBorn(Object date) {
    return 'تاريخ الميلاد $date';
  }

  @override
  String get testBornUnknown => 'تاريخ الميلاد غير مسجل';

  @override
  String get testMyTitle => 'نتائجي';

  @override
  String get testMyOne => 'فحصي';

  @override
  String get testMySubtitle => 'الفحوص التي طلبها أطباؤكم، والنتائج التي راجعوها.';

  @override
  String get testNoTests => 'لا توجد فحوص بعد';

  @override
  String get testNoTestsHint => 'تظهر هنا الفحوص التي يطلبها طبيبكم.';

  @override
  String get testDoctor => 'الطبيب';

  @override
  String get testHospital => 'المستشفى';

  @override
  String get testOrderedOn => 'تاريخ الطلب';

  @override
  String get testPreparation => 'قبل الفحص';

  @override
  String get testResult => 'النتيجة';

  @override
  String get testPatientNoteResultedCorrecting => 'يجري تصحيح هذه النتيجة. سيطلع عليها طبيبكم مرة أخرى.';

  @override
  String get testPatientNoteResulted => 'بانتظار طبيبكم. يمكنكم قراءة النتيجة بعد أن يراجعها.';

  @override
  String get testPatientNoteOrdered => 'ما زال يجب إجراء هذا الفحص. أحضروا بطاقة هويتكم.';

  @override
  String get testPatientNoteStarted => 'يجري الآن تنفيذ هذا الفحص.';

  @override
  String get testPatientNoteStopped => 'تعذر إجراء هذا الفحص. اسألوا طبيبكم عن الخطوة التالية.';

  @override
  String get testPatientNoteCancelled => 'ألغى طبيبكم هذا الفحص. لا يلزمكم إجراؤه.';

  @override
  String visitPlacePlannedRoom(String room) {
    return '$room (مخطط لها)';
  }

  @override
  String get visitPlaceRoomToBeSet => 'لم تُحدد الغرفة بعد';

  @override
  String get visitPlaceClinicianTitlesDoctor => 'د.';

  @override
  String get visitPlaceClinicianTitlesNurse => 'ممرض';

  @override
  String get visitTitle => 'الزيارة';

  @override
  String get visitSection => 'الزيارة';

  @override
  String get visitPatientNotArrived => 'لم يتم تسجيل وصول المريض.';

  @override
  String get visitNoRoom => 'لا توجد غرفة مخصصة لكم اليوم. اطلبوا من مسؤول الجداول تخصيص غرفة.';

  @override
  String visitCheckIn(Object room) {
    return 'تسجيل الوصول إلى $room';
  }

  @override
  String visitCheckedIn(Object room) {
    return 'تم تسجيل وصولكم إلى $room.';
  }

  @override
  String visitInRoom(Object room, Object until) {
    return 'أنتم في $room، والمخطط حتى $until.';
  }

  @override
  String get visitCheckOut => 'تسجيل المغادرة';

  @override
  String visitCheckedOut(Object room) {
    return 'تم تسجيل مغادرتكم من $room.';
  }

  @override
  String get visitStart => 'بدء الزيارة';

  @override
  String get visitNotStarted => 'لم تبدأ هذه الزيارة بعد.';

  @override
  String get visitStarted => 'بدأت الزيارة.';

  @override
  String get visitDoctor => 'الطبيب';

  @override
  String get visitStartedAt => 'وقت البدء';

  @override
  String get visitEndedAt => 'وقت الانتهاء';

  @override
  String get visitSummary => 'الملخص';

  @override
  String get visitTreatments => 'العلاجات';

  @override
  String get visitNoTreatments => 'لم يتم تسجيل علاجات بعد';

  @override
  String get visitAddTreatment => 'إضافة علاج';

  @override
  String get visitTreatmentAdded => 'تمت إضافة العلاج.';

  @override
  String get visitTreatmentAlreadySaved => 'سبق حفظ هذا العلاج. تحققوا من القائمة.';

  @override
  String get visitTreatmentType => 'العلاج';

  @override
  String get visitChooseTreatment => 'اختاروا علاجًا';

  @override
  String get visitWhatWasDone => 'ما تم عمله';

  @override
  String get visitOutcome => 'النتيجة';

  @override
  String visitOutcomeLine(Object outcome) {
    return 'النتيجة النهائية: $outcome';
  }

  @override
  String visitTypeDetail(Object categories, Object minutes) {
    return '$categories · $minutes د';
  }

  @override
  String get visitHandOver => 'تسليم';

  @override
  String get visitHandOverTitle => 'تسليم هذه الزيارة';

  @override
  String get visitHandOverHint =>
      'يستلم الطبيب الموجود في الغرفة الزيارة فورًا. أما الطبيب المتاح في مكان آخر فيُسأل أولًا، وتبقون مسؤولين حتى يقبل.';

  @override
  String get visitNoCandidates =>
      'لا يوجد طبيب آخر من فريق رعاية هذا المريض في الغرفة، أو في العمل ومتاح. يمكن لمسؤول النظام إضافة طبيب إلى فريق الرعاية.';

  @override
  String get visitCheckAgain => 'التحقق مرة أخرى';

  @override
  String get visitReason => 'السبب';

  @override
  String visitHandedOver(Object name) {
    return 'تم تسليم الزيارة إلى $name.';
  }

  @override
  String get visitFinish => 'إنهاء الزيارة';

  @override
  String get visitFinishTitle => 'إنهاء هذه الزيارة';

  @override
  String get visitFinishHint => 'يمكن للمريض قراءة هذا الملخص بعد انتهاء الزيارة. لا يمكن تغييره بعد ذلك.';

  @override
  String get visitFinished => 'انتهت الزيارة. يمكن للمريض الآن قراءة الملخص.';

  @override
  String get visitCategoriesConsultation => 'استشارة';

  @override
  String get visitCategoriesProcedure => 'إجراء طبي';

  @override
  String get visitCategoriesImaging => 'أشعة';

  @override
  String get visitCategoriesLaboratory => 'مختبر';

  @override
  String get visitCategoriesEmergency => 'طوارئ';

  @override
  String get visitCategoriesTherapy => 'جلسات علاجية';

  @override
  String get attendanceStylesDayPresent => 'في الوقت المحدد';

  @override
  String get attendanceStylesDayLate => 'متأخر';

  @override
  String get attendanceStylesDayAbsent => 'غائب';

  @override
  String get attendanceStylesDayOnLeave => 'في إجازة';

  @override
  String get attendanceStylesDayOffDay => 'يوم راحة';

  @override
  String get attendanceStylesDayNotInYet => 'لم يحضر بعد';

  @override
  String get attendanceStylesDayNoSchedule => 'لم تُحدد ساعات';

  @override
  String get controlStylesControlStylesSemiControlled => 'شبه مراقب';

  @override
  String get controlStylesControlStylesControlled => 'مراقب';

  @override
  String get fileStylesClosedQuarantined => 'بانتظار فحص الملف';

  @override
  String get fileStylesClosedRejected => 'تمت إزالة هذا الملف لأنه قد يكون ضارًا.';

  @override
  String get fileStylesClosedRevoked => 'لم يعد متاحًا';

  @override
  String get guardianStylesRelationshipLabelsFather => 'الأب';

  @override
  String get guardianStylesRelationshipLabelsMother => 'الأم';

  @override
  String get guardianStylesRelationshipLabelsLegalGuardian => 'وصي قانوني';

  @override
  String get guardianStylesFilterOption => 'الأب';

  @override
  String get guardianStylesFilterOption2 => 'الأم';

  @override
  String get guardianStylesFilterOption3 => 'وصي قانوني';

  @override
  String get guardianStylesStatusWaiting => 'بانتظار المستشفى';

  @override
  String get guardianStylesStatusConfirmed => 'مؤكد';

  @override
  String get guardianStylesStatusRefused => 'مرفوض';

  @override
  String get guardianStylesStatusEnded => 'منتهٍ';

  @override
  String get hospitalStylesOpeningOpen24Hours => 'مفتوح 24 ساعة';

  @override
  String get hospitalStylesOpeningOpenNow => 'مفتوح الآن';

  @override
  String get hospitalStylesOpeningClosingSoon => 'يغلق قريبًا';

  @override
  String get hospitalStylesOpeningClosedNow => 'مغلق الآن';

  @override
  String get hospitalStylesTypePublic => 'حكومي';

  @override
  String get hospitalStylesTypePrivate => 'خاص';

  @override
  String get identityStylesUserTypeLabelsPatient => 'مريض';

  @override
  String get identityStylesUserTypeLabelsDoctor => 'الطبيب';

  @override
  String get identityStylesUserTypeLabelsNurse => 'ممرض';

  @override
  String get identityStylesUserTypeLabelsPharmacist => 'صيدلي';

  @override
  String get identityStylesUserTypeLabelsAdministrator => 'مسؤول النظام';

  @override
  String get identityStylesUserTypeLabelsEmployee => 'موظف';

  @override
  String get identityStylesUserTypeLabelsAccountant => 'محاسب';

  @override
  String get licenceStylesLicenceStylesMissing => 'غير موجود';

  @override
  String get licenceStylesLicenceStylesExpired => 'منتهي الصلاحية';

  @override
  String get licenceStylesLicenceStylesExpiresSoon => 'ينتهي قريبًا';

  @override
  String get licenceStylesLicenceStylesValid => 'سارٍ';

  @override
  String get payrollStylesRunDraft => 'مسودة';

  @override
  String get payrollStylesRunApproved => 'تمت الموافقة';

  @override
  String get payrollStylesRunPaid => 'تم الدفع';

  @override
  String get prescriptionStylesStatusIssued => 'قيد الانتظار';

  @override
  String get prescriptionStylesStatusPartiallyCollected => 'تم الاستلام جزئيًا';

  @override
  String get prescriptionStylesStatusCollected => 'تم الاستلام';

  @override
  String get prescriptionStylesStatusCancelled => 'ملغى';

  @override
  String get statusStylesBookingRequested => 'قيد الانتظار';

  @override
  String get statusStylesBookingConfirmed => 'مؤكد';

  @override
  String get statusStylesBookingCancelled => 'مسحوب';

  @override
  String get statusStylesBookingRejected => 'مرفوض';

  @override
  String get statusStylesBookingExpired => 'منتهي الصلاحية';

  @override
  String get statusStylesStaffRequestRequested => 'قيد الانتظار';

  @override
  String get statusStylesStaffRequestApproved => 'تمت الموافقة';

  @override
  String get statusStylesStaffRequestRejected => 'مرفوض';

  @override
  String get statusStylesStaffRequestCancelled => 'ملغى';

  @override
  String get statusStylesPrivacyRequestWaiting => 'قيد الانتظار';

  @override
  String get statusStylesPrivacyRequestAnswered => 'تم الرد';

  @override
  String get statusStylesPrivacyRequestWithdrawn => 'مسحوب';

  @override
  String get statusStylesPrivacyOutcomeDone => 'تم';

  @override
  String get statusStylesPrivacyOutcomePartly => 'تم جزئيًا';

  @override
  String get statusStylesPrivacyOutcomeRefused => 'مرفوض';

  @override
  String get statusStylesLeaveRequested => 'قيد الانتظار';

  @override
  String get statusStylesLeaveApproved => 'تمت الموافقة';

  @override
  String get statusStylesLeaveRejected => 'مرفوض';

  @override
  String get statusStylesLeaveCancelled => 'ملغى';

  @override
  String get statusStylesAppointmentScheduled => 'مجدول';

  @override
  String get statusStylesAppointmentCancelled => 'ملغى';

  @override
  String get statusStylesAppointmentCheckedIn => 'تم تسجيل الوصول';

  @override
  String get statusStylesAppointmentNoShow => 'فائت';

  @override
  String get statusStylesAppointmentInProgress => 'جارٍ الآن';

  @override
  String get statusStylesAppointmentCompleted => 'مكتمل';

  @override
  String get statusStylesAppointmentNotSeen => 'لم تتم المعاينة';

  @override
  String get testStylesUrgent => 'عاجل';

  @override
  String get testStylesComparisonBelow => 'أقل من المجال';

  @override
  String get testStylesComparisonInside => 'ضمن المجال';

  @override
  String get testStylesComparisonAbove => 'أعلى من المجال';

  @override
  String get testStylesComparisonNotCompared => 'لم تتم المقارنة';

  @override
  String get testStylesStaffOrdered => 'تم الطلب';

  @override
  String get testStylesStaffStarted => 'بدأ';

  @override
  String get testStylesStaffResulted => 'تم إرسال النتيجة';

  @override
  String get testStylesStaffStopped => 'تم الإيقاف';

  @override
  String get testStylesStaffCancelled => 'ملغى';

  @override
  String get testStylesWaiting => 'بانتظار طبيبكم';

  @override
  String get testStylesPatientOrdered => 'مطلوب إجراؤه';

  @override
  String get testStylesPatientStarted => 'قيد الإجراء';

  @override
  String get testStylesPatientStopped => 'لم يتم إجراؤه';

  @override
  String get testStylesPatientCancelled => 'ملغى';

  @override
  String get testStylesForStaffWaitingForReview => 'للمراجعة';

  @override
  String get testStylesForStaffCorrecting => 'تم التصحيح، للمراجعة';

  @override
  String get testStylesForStaffReviewed => 'تمت المراجعة';

  @override
  String get testStylesForPatientCorrecting => 'قيد التصحيح';

  @override
  String get testStylesForPatientReviewed => 'النتيجة جاهزة';

  @override
  String get visitStylesHistoryActive => 'نشطة';

  @override
  String get visitStylesHistoryResolved => 'زالت';

  @override
  String get visitStylesHistoryUnknown => 'غير معروف';

  @override
  String get shiftRulesShiftQuickStart => 'الصباح';

  @override
  String get shiftRulesShiftQuickStart2 => 'نهارية';

  @override
  String get shiftRulesShiftQuickStart3 => 'المساء';

  @override
  String get shiftRulesShiftQuickStart4 => 'ليلًا';

  @override
  String get appTagline => 'رعايتكم، في خط زمني واحد هادئ.';

  @override
  String get notificationSentencesBookingConfirmed => 'تم تأكيد حجزكم';

  @override
  String get notificationSentencesBookingRejected => 'تم رفض طلب حجزكم';

  @override
  String get notificationSentencesAppointmentCancelled => 'تم إلغاء موعد';

  @override
  String get notificationSentencesVisitCancelled => 'ألغى المستشفى زيارتكم';

  @override
  String get notificationSentencesVisitCancelledAsAsked => 'أُلغيت زيارتكم بناءً على طلبكم';

  @override
  String get notificationSentencesPrescriptionReady => 'لديكم وصفة طبية جديدة';

  @override
  String get notificationSentencesPrescriptionCancelled => 'تم إلغاء وصفة طبية';

  @override
  String get notificationSentencesPaymentRecorded => 'تم تسجيل دفعتكم';

  @override
  String get notificationSentencesRefundRecorded => 'تم تسجيل المبلغ المسترد لكم';

  @override
  String get notificationSentencesLeaveApproved => 'تمت الموافقة على طلب إجازتكم';

  @override
  String get notificationSentencesLeaveRejected => 'تم رفض طلب إجازتكم';

  @override
  String get notificationSentencesStaffRequestApproved => 'تمت الموافقة على طلبكم إلى الموارد البشرية';

  @override
  String get notificationSentencesStaffRequestRejected => 'تم رفض طلبكم إلى الموارد البشرية';

  @override
  String get notificationSentencesPayslipApproved => 'تم اعتماد قسيمة راتبكم';

  @override
  String get notificationSentencesChatMessage => 'لديكم رسالة جديدة';

  @override
  String get notificationSentencesTestResultSent => 'نتيجة فحص جاهزة للمراجعة';

  @override
  String get notificationSentencesTestResultUrgent => 'نتيجة فحص عاجلة جاهزة';

  @override
  String get notificationSentencesTestStopped => 'تعذر إجراء فحص';

  @override
  String get notificationSentencesTestResultReviewed => 'نتيجة فحص جاهزة';

  @override
  String get notificationSentencesTakeoverAsked => 'طُلب منكم استلام زيارة';

  @override
  String get notificationSentencesTakeoverAccepted => 'استلم أحد الزملاء الزيارة';

  @override
  String get notificationSentencesTakeoverDeclined => 'لا يمكن لأحد الزملاء استلام الزيارة';

  @override
  String get notificationSentencesPrivacyRequestReceived => 'طلب خصوصية قيد الانتظار';

  @override
  String get notificationSentencesPrivacyRequestDue => 'يقترب موعد الرد على طلب خصوصية';

  @override
  String get notificationSentencesPrivacyRequestAnswered => 'تم الرد على طلب الخصوصية الخاص بكم';

  @override
  String get notificationSentencesGuardianshipAsked => 'يوجد طلب لرعاية طفل';

  @override
  String get notificationSentencesGuardianshipDecided => 'تم الرد على طلبكم الخاص بطفل';

  @override
  String get notificationSentencesGuardianshipEnded => 'انتهى وصولكم إلى رعاية طفل';

  @override
  String get notificationSentencesChildGrowsUp => 'سيتولى طفل ترعونه رعايته بنفسه قريبًا';

  @override
  String get notificationSentencesLicenceExpiresSoon => 'ينتهي ترخيصكم قريبًا';

  @override
  String get notificationSentencesLicenceExpired => 'انتهى ترخيصكم';

  @override
  String get notificationSentencesStaffLicenceExpiresSoon => 'ترخيص أحد الموظفين ينتهي قريبًا';

  @override
  String get notificationSentencesStaffLicenceExpired => 'انتهى ترخيص أحد الموظفين';

  @override
  String get serverErrorAbsenceSessionNotFound => 'لم يتم العثور على جلسة الغياب.';

  @override
  String get serverErrorAccessDenied => 'لا تملكون صلاحية لهذا الإجراء.';

  @override
  String get serverErrorAccountingAlreadySetUp => 'تم إعداد دفاتر هذه المؤسسة من قبل.';

  @override
  String get serverErrorAccountingNotSetUp => 'أعدّوا دفاتر هذه المؤسسة أولًا.';

  @override
  String get serverErrorAccountHasChildren => 'لهذا الحساب حسابات فرعية.';

  @override
  String get serverErrorAccountHasTransactions => 'لهذا الحساب بنود قيود؛ أرشفوه بدلًا من حذفه.';

  @override
  String get serverErrorAccountInvalidParent => 'يجب أن يكون الحساب الأعلى حسابًا تجميعيًا من النوع نفسه، دون حلقات.';

  @override
  String get serverErrorAccountMappingInvalid => 'يتطلب الربط حسابًا فرعيًا نشطًا من النوع المطابق.';

  @override
  String get serverErrorAccountMappingMissing => 'اربطوا أولًا كل حساب تستخدمه القيود التلقائية.';

  @override
  String get serverErrorAccountNotFound => 'لم يتم العثور على الحساب.';

  @override
  String get serverErrorAccountNotPostable => 'لا يمكن استخدام غير الحسابات الفرعية النشطة في بنود القيد.';

  @override
  String get serverErrorAccountNumberTaken => 'رقم الحساب مستخدم من قبل.';

  @override
  String get serverErrorAccountSystemProtected => 'لا يمكن حذف حسابات النظام أو الحسابات المربوطة أو أرشفتها.';

  @override
  String get serverErrorAppointmentNotFound => 'لم يتم العثور على الموعد.';

  @override
  String get serverErrorArabicNameExists => 'هناك عنصر آخر يحمل هذا الاسم العربي.';

  @override
  String get serverErrorArabicNameInvalid => 'اكتبوا الاسم بحروف عربية، بما لا يزيد على 200 حرف.';

  @override
  String get serverErrorArabicNameTargetNotFound => 'لم يُعثر على هذا العنصر.';

  @override
  String get serverErrorAssignmentCodeExists => 'رمز التعيين مستخدم من قبل.';

  @override
  String get serverErrorAssignmentDepartmentInvalid => 'قسم التعيين غير صالح.';

  @override
  String get serverErrorAssignmentHospitalInvalid => 'مستشفى التعيين غير صالح.';

  @override
  String get serverErrorAssignmentIntervalInvalid => 'فترة التعيين غير صالحة.';

  @override
  String get serverErrorAssignmentNotFound => 'لم يتم العثور على التعيين.';

  @override
  String get serverErrorAssignmentOutsideEmployment => 'التعيين خارج مدة التوظيف.';

  @override
  String get serverErrorAssignmentOverlap => 'يتداخل هذا التعيين مع تعيين آخر.';

  @override
  String get serverErrorAssignmentPositionInvalidOrCredentialRequired => 'المنصب غير صالح أو يتطلب مؤهلًا مهنيًا.';

  @override
  String get serverErrorAssignmentStillActive => 'لا يمكن إعادة ربط إلا تعيين منتهٍ.';

  @override
  String get serverErrorAttendanceDateInvalid => 'اختاروا يومًا لا يتجاوز اليوم، ضمن السنة الماضية.';

  @override
  String get serverErrorAuthenticationRequired => 'يلزم تسجيل الدخول.';

  @override
  String get serverErrorBookingNotFound => 'لم يتم العثور على الحجز.';

  @override
  String get serverErrorCareTeamExists => 'هذا الطبيب ضمن فريق رعاية المريض من قبل.';

  @override
  String get serverErrorCareTeamNotFound => 'لم يتم العثور على التعيين.';

  @override
  String get serverErrorChargeNotFound => 'لم يتم العثور على الرسوم.';

  @override
  String get serverErrorChargeNotPayable => 'لا يوجد مبلغ متبقٍّ للدفع في هذه الرسوم.';

  @override
  String get serverErrorChatCrossHospital =>
      'لا تتجاوز المحادثات المستشفى الواحد: هذا الشخص لا ينتمي إلى هذا المستشفى.';

  @override
  String get serverErrorChatIdempotencyConflict => 'استُخدم مفتاح الرسالة هذا لرسالة أخرى.';

  @override
  String get serverErrorChatMessageEmpty => 'تحتاج الرسالة إلى نص أو مرفق.';

  @override
  String get serverErrorChatMessageNotFound => 'لم يتم العثور على الرسالة.';

  @override
  String get serverErrorChatNotFound => 'لم يتم العثور على المحادثة.';

  @override
  String get serverErrorChatNotSender => 'لا يمكن تغيير هذه الرسالة إلا لمرسلها.';

  @override
  String get serverErrorChatPartnerNotAllowed => 'لا يمكنكم بدء محادثة مع هذا الشخص.';

  @override
  String get serverErrorChatReactionInvalid => 'هذا التفاعل غير متاح.';

  @override
  String get serverErrorChatSupportUnavailable => 'دعم المرضى غير متاح في هذا المستشفى.';

  @override
  String get serverErrorCityCodeExists => 'رمز المدينة مستخدم من قبل.';

  @override
  String get serverErrorCityNotFound => 'لم يتم العثور على المدينة.';

  @override
  String get serverErrorClosureExists => 'هذا المستشفى مغلق في ذلك اليوم من قبل.';

  @override
  String get serverErrorClosureInvalid => 'يكون الإغلاق اليوم أو لاحقًا، وتكون الإحالة إلى مستشفى نشط آخر في المؤسسة.';

  @override
  String get serverErrorClosureNotFound => 'لم يتم العثور على الإغلاق.';

  @override
  String get serverErrorCompanyInactive => 'الشركة غير نشطة.';

  @override
  String get serverErrorCompanyNotFound => 'لم يتم العثور على الشركة.';

  @override
  String get serverErrorConfirmedBookingWithoutAppointment => 'الحجز المؤكد ليس له موعد.';

  @override
  String get serverErrorCountryCodeExists => 'رمز الدولة مستخدم من قبل.';

  @override
  String get serverErrorCountryInactive => 'الدولة غير نشطة.';

  @override
  String get serverErrorCountryNotFound => 'لم يتم العثور على الدولة.';

  @override
  String get serverErrorCountryProviderInvalid =>
      'أرسل مزوّد بيانات الدول بيانات لا يمكن لـ CareTrack استخدامها؛ لم يتغير شيء.';

  @override
  String get serverErrorCountryProviderUnavailable =>
      'مزوّد بيانات الدول غير مُعدّ أو لا يمكن الوصول إليه؛ لم يتغير شيء.';

  @override
  String get serverErrorCoverageCityExists => 'هذه المدينة مشمولة من قبل.';

  @override
  String get serverErrorCoverageCityNotFound => 'لم يتم العثور على المدينة المشمولة.';

  @override
  String get serverErrorCoverageCountryMismatch => 'يجب أن تكون المدينة المشمولة في دولة المستشفى.';

  @override
  String get serverErrorCoverageIntervalInvalid => 'يجب أن يقع تخصيص الغرفة ضمن جزء قادم من مناوبة الطبيب.';

  @override
  String get serverErrorCoverageNotFound => 'لم يتم العثور على تخصيص الغرفة.';

  @override
  String get serverErrorCoverageOverlap => 'الغرفة أو الطبيب مخصص من قبل في هذه الفترة.';

  @override
  String get serverErrorCprExists => 'رقم الهوية هذا مسجل من قبل.';

  @override
  String get serverErrorCprInvalid => 'صيغة الرقم الشخصي غير صالحة.';

  @override
  String get serverErrorDataConflict => 'يتعارض التغيير المطلوب مع بيانات موجودة.';

  @override
  String get serverErrorDepartmentCodeExists => 'رمز القسم مستخدم من قبل.';

  @override
  String get serverErrorDepartmentNotFound => 'لم يتم العثور على القسم.';

  @override
  String get serverErrorDepartmentParentInvalid => 'يجب أن يكون القسم الأعلى قسمًا نشطًا في هذا المستشفى.';

  @override
  String get serverErrorDispenseNotFound => 'لم يتم العثور على عملية الصرف.';

  @override
  String get serverErrorEmployeeNotAssigned => 'اربطوا الشخص أولًا بمنصب في هذا المستشفى.';

  @override
  String get serverErrorEmployeeTypeInvalid => 'لا يُربط المرضى بالمناصب.';

  @override
  String get serverErrorEmploymentCodeExists => 'رمز التوظيف مستخدم من قبل.';

  @override
  String get serverErrorEmploymentDatesInvalid => 'تواريخ التوظيف غير صالحة.';

  @override
  String get serverErrorEmploymentInactive => 'التوظيف غير نشط.';

  @override
  String get serverErrorEmploymentNotFound => 'لم يتم العثور على التوظيف.';

  @override
  String get serverErrorEmploymentOverlap => 'يتداخل هذا التوظيف مع توظيف آخر.';

  @override
  String get serverErrorEnrollmentExists => 'أنتم مسجلون من قبل كمريض في هذا المستشفى.';

  @override
  String get serverErrorFamilyHistoryInvalid => 'بيانات التاريخ العائلي غير صالحة.';

  @override
  String get serverErrorFilterInvalid => 'البحث غير صالح.';

  @override
  String get serverErrorFiscalLaterPeriodClosed => 'هناك فترة لاحقة مغلقة؛ أعيدوا فتحها أولًا.';

  @override
  String get serverErrorFiscalPeriodClosed => 'الفترة المالية لهذا التاريخ مغلقة.';

  @override
  String get serverErrorFiscalPeriodHasDrafts => 'رحّلوا مسودات قيود هذه الفترة أو احذفوها أولًا.';

  @override
  String get serverErrorFiscalPeriodLocked => 'الفترة المالية مقفلة.';

  @override
  String get serverErrorFiscalPeriodMissing => 'لا توجد فترة مالية تشمل هذا التاريخ.';

  @override
  String get serverErrorFiscalPeriodNotFound => 'لم يتم العثور على الفترة المالية.';

  @override
  String get serverErrorFiscalPreviousPeriodOpen => 'أغلقوا الفترات السابقة أولًا.';

  @override
  String get serverErrorFiscalStateInvalid => 'لا يُسمح بهذا التغيير في حالة الفترة المالية.';

  @override
  String get serverErrorFiscalYearInvalid =>
      'تبدأ السنة المالية في أول يوم من الشهر وتستمر من شهر واحد إلى 12 شهرًا كاملًا.';

  @override
  String get serverErrorFiscalYearNotFound => 'لم يتم العثور على السنة المالية.';

  @override
  String get serverErrorFiscalYearOverlap => 'لا يمكن أن تتداخل السنوات المالية.';

  @override
  String get serverErrorHospitalCodeExists => 'رمز المستشفى مستخدم من قبل.';

  @override
  String get serverErrorHospitalCountryRequired => 'دولة المستشفى مطلوبة.';

  @override
  String get serverErrorHospitalLocationMismatch => 'يجب أن يطابق موقع المستشفى الدولة والمدينة المختارتين.';

  @override
  String get serverErrorIdentitySubjectExists => 'معرّف المستخدم مسجل من قبل.';

  @override
  String get serverErrorInternalError => 'حدث خطأ ما.';

  @override
  String get serverErrorJournalAlreadyReversed => 'تم عكس هذا القيد من قبل.';

  @override
  String get serverErrorJournalEntryNotEditable => 'لا يمكن تغيير غير المسودات اليدوية.';

  @override
  String get serverErrorJournalEntryNotFound => 'لم يتم العثور على القيد.';

  @override
  String get serverErrorJournalLineInvalid => 'يحتاج القيد إلى بندين على الأقل، لكل منهما مبلغ في جانب واحد فقط.';

  @override
  String get serverErrorJournalReversalNotAllowed => 'لا يمكن عكس غير القيود اليدوية المرحّلة.';

  @override
  String get serverErrorJournalSelfPost => 'يجب أن يرحّل محاسب آخر القيد الذي يتجاوز حد الترحيل الذاتي.';

  @override
  String get serverErrorJournalUnbalanced => 'يجب أن يتساوى المدين والدائن وألا يكونا صفرًا.';

  @override
  String get serverErrorLastAdminRequired => 'لا يمكن إزالة آخر مسؤول نشط للمنصة.';

  @override
  String get serverErrorLeaveNoteRequired => 'اذكروا سبب رفض الطلب.';

  @override
  String get serverErrorLeaveNotFound => 'لم يتم العثور على طلب الإجازة.';

  @override
  String get serverErrorLeaveTypeNameTaken => 'يحمل نوع إجازة آخر هذا الاسم.';

  @override
  String get serverErrorLeaveTypeNotFound => 'لم يتم العثور على نوع الإجازة.';

  @override
  String get serverErrorManagerInvalid => 'يجب أن يعمل المدير في هذا القسم أو في قسم أعلى منه.';

  @override
  String get serverErrorManagerLoop => 'سيجعل هذا الشخص مديرًا لنفسه.';

  @override
  String get serverErrorManagerNotAssigned => 'يجب أن يكون المدير مرتبطًا بمنصب في هذا المستشفى.';

  @override
  String get serverErrorManagerSelf => 'لا يمكن أن يكون الشخص مديرًا لنفسه.';

  @override
  String get serverErrorMediaReadFailed => 'تعذرت قراءة الملف.';

  @override
  String get serverErrorMediaStoreFailed => 'تعذر حفظ الملف.';

  @override
  String get serverErrorMediaTypeUnsupported => 'نوع الملف غير مدعوم.';

  @override
  String get serverErrorMedicalHistoryInvalid => 'بيانات التاريخ المرضي غير صالحة.';

  @override
  String get serverErrorMedicineCountryScopeInvalid => 'نطاق دولة الدواء غير صالح.';

  @override
  String get serverErrorMedicineNotFound => 'لم يتم العثور على الدواء.';

  @override
  String get serverErrorMethodNotAllowed => 'هذه الطريقة غير مسموح بها.';

  @override
  String get serverErrorNationalityCountryInvalid => 'دولة الجنسية غير صالحة.';

  @override
  String get serverErrorNotificationNotFound => 'لم يتم العثور على الإشعار.';

  @override
  String get serverErrorNotificationPreferencesInvalid => 'اذكروا كل نوع من الإشعارات مرة واحدة.';

  @override
  String get serverErrorNotificationQuietHoursInvalid => 'تحتاج ساعات الهدوء إلى بداية ونهاية مختلفتين.';

  @override
  String get serverErrorNotAcceptable => 'نوع الاستجابة غير مقبول.';

  @override
  String get serverErrorOpeningHoursInvalid => 'لا يمكن أن تتداخل فترات العمل أو تكون فارغة.';

  @override
  String get serverErrorOrganizationNotFound => 'لم يتم العثور على المؤسسة.';

  @override
  String get serverErrorPageInvalid => 'يجب ألا يكون رقم الصفحة سالبًا، وأن يكون حجمها بين 1 و100.';

  @override
  String get serverErrorPatientEnrollmentRequired => 'يتطلب دور المريض تسجيلًا نشطًا في المستشفى.';

  @override
  String get serverErrorPatientHospitalInvalid => 'التسجيل في المستشفى للمرضى.';

  @override
  String get serverErrorPatientHospitalRequired => 'مستشفى المريض مطلوب.';

  @override
  String get serverErrorPatientNotFound => 'لم يتم العثور على المريض في المستشفى.';

  @override
  String get serverErrorPatientTimeTaken => 'لديكم زيارة أو مناوبة في ذلك الوقت، في هذا المستشفى أو في غيره.';

  @override
  String get serverErrorPaymentExceedsOutstanding => 'الدفعة أكبر من المبلغ المتبقي في الرسوم.';

  @override
  String get serverErrorPaymentNotFound => 'لم يتم العثور على الدفعة.';

  @override
  String get serverErrorPayrollAdjustmentInvalid => 'يحتاج التعديل إلى وصف ومبلغ غير الصفر.';

  @override
  String get serverErrorPayrollPeriodInvalid => 'اختاروا هذا الشهر أو شهرًا سابقًا.';

  @override
  String get serverErrorPayrollRunExists => 'لهذا المستشفى مسير رواتب لذلك الشهر من قبل.';

  @override
  String get serverErrorPayrollRunNotFound => 'لم يتم العثور على مسير الرواتب.';

  @override
  String get serverErrorPayrollStateInvalid => 'لم يعد من الممكن تغيير مسير الرواتب بهذه الطريقة.';

  @override
  String get serverErrorPayslipNotFound => 'لم يتم العثور على قسيمة الراتب.';

  @override
  String get serverErrorPharmacyNotFound => 'لم يتم العثور على الصيدلية.';

  @override
  String get serverErrorPickupNotFound => 'لم يتم العثور على عملية الاستلام.';

  @override
  String get serverErrorPositionCodeExists => 'رمز المنصب مستخدم من قبل.';

  @override
  String get serverErrorPositionNotFound => 'لم يتم العثور على المنصب.';

  @override
  String get serverErrorPrescriptionItemNotFound => 'لم يتم العثور على الدواء في الوصفة الطبية.';

  @override
  String get serverErrorPrescriptionNotFound => 'لم يتم العثور على الوصفة الطبية.';

  @override
  String get serverErrorPriceInvalid => 'يحدد سعر الدواء دواءً نشطًا في هذا المستشفى؛ ولا يحدد سعر الاستشارة أي دواء.';

  @override
  String get serverErrorPrivacyRequestNotFound => 'لم يتم العثور على طلب الخصوصية.';

  @override
  String get serverErrorPrivacyRequestOwn => 'يجب أن يرد أحد الزملاء على طلبكم.';

  @override
  String get serverErrorReasonRequired => 'سبب الإلغاء مطلوب.';

  @override
  String get serverErrorReceiptNotFound => 'لم يتم العثور على الإيصال.';

  @override
  String get serverErrorRefundExceedsPayment => 'المبلغ المسترد أكبر من المتبقي القابل للاسترداد من الدفعة.';

  @override
  String get serverErrorReportRangeInvalid => 'اختاروا مدة لا تزيد على 24 شهرًا.';

  @override
  String get serverErrorRequestInvalid => 'بيانات الطلب غير صالحة.';

  @override
  String get serverErrorResidenceCountryInvalid => 'دولة الإقامة غير صالحة.';

  @override
  String get serverErrorRoleAlreadyGranted => 'هذا الدور ممنوح من قبل في هذا النطاق.';

  @override
  String get serverErrorRoleGrantFromPosition => 'جاء هذا الدور مع منصب؛ ألغوا ربط المنصب بدلًا من ذلك.';

  @override
  String get serverErrorRoleGrantNotFound => 'لم يتم العثور على الدور الممنوح.';

  @override
  String get serverErrorRoleNotAssignable => 'لا يمكن أن يأتي دور المريض أو المسؤول مع منصب.';

  @override
  String get serverErrorRoleNotFound => 'لم يتم العثور على الدور.';

  @override
  String get serverErrorRoleScopeInvalid => 'يتطلب دور مسؤول المنصة حساب مسؤول ونطاق المؤسسة.';

  @override
  String get serverErrorRoomCodeExists => 'رمز الغرفة مستخدم من قبل.';

  @override
  String get serverErrorRoomNotFound => 'لم يتم العثور على الغرفة.';

  @override
  String get serverErrorRouteNotFound => 'لم يتم العثور على المسار.';

  @override
  String get serverErrorSalaryEmployeeInvalid => 'الرواتب للموظفين المعيّنين في مستشفياتكم.';

  @override
  String get serverErrorSickNoteDatesInvalid =>
      'تحتاج الإجازة المرضية إلى يوم راحة أول وأخير، من يوم الزيارة، بما لا يزيد على 30 يومًا.';

  @override
  String get serverErrorSortUnsupported => 'هذا الترتيب غير مدعوم.';

  @override
  String get serverErrorStaffRequestNotFound => 'لم يتم العثور على طلب الموظف.';

  @override
  String get serverErrorStockLotNotFound => 'لم يتم العثور على تشغيلة المخزون.';

  @override
  String get serverErrorSuccessorInvalid => 'يجب أن يكون الطبيب المستلم غير الطبيب الحالي.';

  @override
  String get serverErrorSupplierNotFound => 'لم يتم العثور على المورّد.';

  @override
  String get serverErrorTemplateNotFound => 'لم يتم العثور على القالب.';

  @override
  String get serverErrorTemplateReadOnly => 'لا يمكن تغيير القوالب الجاهزة؛ انسخوا القالب أولًا.';

  @override
  String get serverErrorTimeZoneInvalid => 'المنطقة الزمنية غير صالحة.';

  @override
  String get serverErrorTreatmentTypeNotFound => 'لم يتم العثور على نوع العلاج في المستشفى.';

  @override
  String get serverErrorUserNotActive => 'يجب أن يكون حساب المستخدم نشطًا.';

  @override
  String get serverErrorUserNotFound => 'لم يتم العثور على المستخدم.';

  @override
  String get serverErrorValidationFailed => 'بعض البيانات المدخلة غير صالحة.';

  @override
  String get serverErrorWorkScheduleInvalid => 'يجب أن ينتهي يوم العمل بعد بدايته.';

  @override
  String get serverErrorWrittenDocumentNeedsVisit => 'يمكن كتابة المستندات بعد وصول المريض.';

  @override
  String get serverErrorWrittenDocumentNotAllowed => 'لا يمكن كتابة هذا المستند إلا لطبيب الزيارة.';

  @override
  String get serverErrorWrittenDocumentNotFound => 'لم يتم العثور على المستند.';
}
