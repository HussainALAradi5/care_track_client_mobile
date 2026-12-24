/// The note for the patient that a doctor is writing, and the version of the result it is about.
class ReviewNote {
  const ReviewNote({this.text = '', this.version});

  final String text;
  final int? version;

  /// The result was corrected after the note was started, so the note may say something wrong.
  bool isOutdated(int? latest) => text.trim().isNotEmpty && version != latest;
}
