/// POST .../test-orders/{orderId}/review body.
class ReviewResultRequest {
  const ReviewResultRequest({required this.version, required this.note});

  /// The version the doctor read.
  final int version;

  /// What the patient reads with the result; left out when empty.
  final String note;

  Map<String, dynamic> toJson() => {'version': version, if (note.trim().isNotEmpty) 'note': note.trim()};
}
