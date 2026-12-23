/// Server NotificationLinkType: what a notification opens.
enum NotificationLinkType {
  appointment('APPOINTMENT'),
  booking('BOOKING'),
  prescription('PRESCRIPTION'),
  payment('PAYMENT'),
  refund('REFUND'),
  leaveRequest('LEAVE_REQUEST'),
  staffRequest('STAFF_REQUEST'),
  payslips('PAYSLIPS'),
  chatConversation('CHAT_CONVERSATION'),

  /// A test, for the doctor who ordered it.
  testOrder('TEST_ORDER'),

  /// The patient's own result.
  testResult('TEST_RESULT'),

  /// An open visit, for a doctor.
  visit('VISIT');

  const NotificationLinkType(this.wire);
  final String wire;

  static NotificationLinkType fromWire(String value) => values.firstWhere((t) => t.wire == value);
}
